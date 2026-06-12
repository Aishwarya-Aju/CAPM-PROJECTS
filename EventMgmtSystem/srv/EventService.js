//Task Requirement and my plan
// EVENT SERVICE :
// ENTITY : EVENTS ,VENUE,SESSIONS
// ACTION : CreateEvent    - create a event with status as Draft
//          PublishEvent(eventid) - to publish a event and change its state from draft to Published
//          Cancel Event (event id,reason) - cancel the event with reason - and cancel all registeration and session related to it 
//          CloseRegistration(eventid) - set status of event as closed.
// Function : getCapacityStatus(eventID)  - get the MaxCapacity from event

const cds = require('@sap/cds');
module.exports = cds.service.impl(async function() {
const { Events, Venues,Sessions,Registrations , EventFeedback,Notifications,SessionPreferences } = this.entities;

 this.after('READ','Events', async (data) => {
        const items = Array.isArray(data) ? data : [data];
        items.forEach(data => {
            if (!data) return;
            switch (data.status) {
                case 'Published':
                    data.statusCriticality = 3; // Green
                    break;
                case 'Draft':
                    data.statusCriticality = 2; // Orange
                    break;
                case 'Cancelled':
                    data.statusCriticality = 1; // Red
                    break;
                case 'RegistrationClosed':
                    data.statusCriticality = 2; // Red
                    break;
                case 'Completed':
                    data.statusCriticality = 3;
                    break;
                default:
                    data.statusCriticality = 0;
            }
        });
    });

      function generateEventCode() {
        return 'EVT' + Math.floor(1000 + Math.random() * 9000);
    }
    this.on('createEvent', async (req) => {
        const {
            //eventCode,
            title,
            description,
            eventType,
            startDatetime,
            endDatetime,
            venue_ID,
            maxCapacity,
            organizer_ID
        } = req.data;
 const eventCode = generateEventCode();
  const allowedEventType = ['Conference','Training','Workshop','Seminar'];
    if (!allowedEventType.includes(eventType)) {
        return req.error(400,
            `Invalid EventType value: ${eventType}`
        );
    }
           if (startDatetime >= endDatetime) {
            return req.error(400, 'End date must be greater than start date');
        }
        if (maxCapacity <= 0) {
            return req.error(400, 'Capacity must be greater than 0');
        }
        const existingEvent = await SELECT.one.from(Events).where({
            eventCode: eventCode
        });
        if (existingEvent) {
            return req.error(400, 'Event code already exists');
        }
        const newEvent = {
            eventCode,
            title,
            description,
            eventType,
            startDatetime,
            endDatetime,
            venue_ID,
            maxCapacity,
            organizer_employeeId : organizer_ID,
            status: 'Draft',
            currentRegistration: 0
        };

        await INSERT.into(Events).entries(newEvent);
        const data = await SELECT.one.from(Events).where({
            eventCode: eventCode
        });
     req.info({message: `Event Created ${data.ID}`});
    
    });

 function generateSessionCode() {
        return 'SES' + Math.floor(1000 + Math.random() * 9000);
    }
 this.on('createSession', async (req) => {
        const ID  =req.params[0].ID;
        const sessionCode = generateSessionCode();
        console.log(ID);
        console.log(sessionCode);
        const {title,speaker,startDatetime,endDatetime,roomNo,maxAttendees} = req.data;
      const event = await SELECT.one.from(Events).where({ID})
  // const startDatetime = event.startDatetime;
   //const endDatetime = event.endDatetime;
        if (startDatetime >= endDatetime) {
            return req.error(400, 'End TIME must be greater than start date');
        }

        if (maxAttendees <= 0) {
            return req.error(400, 'Attendees must be greater than 0');
        }

        const existingSession = await SELECT.one.from(Sessions).where({
            sessionCode : sessionCode
        });

        if (existingSession) {
            return req.error(400, 'The Session code already exists');
        }

        const newSession= {event_ID:ID,sessionCode,title,speaker,startDatetime,endDatetime,roomNo,maxAttendees
        
        };
        await INSERT.into(Sessions).entries(newSession);
           req.info({message: `Event Session Created`});
    });


this.on('publishEvent', async (req) => {
        const ID = req.params[0].ID;
      //  console.log('Publish button clicked');
        await UPDATE(Events).set({status: 'Published'}).where({ ID });
req.info({ message: 'Updated successfully!'});
});

this.on('markAsCompleted', async (req) => {
        const ID = req.params[0].ID;
      //  console.log('mark as completed is  clicked');
        await UPDATE(Events).set({status: 'Completed'}).where({ ID });
req.info({ message: 'Updated successfully!'});
});

this.on('cancelEvent', async (req) => {
  //console.log('Cancel button clicked and function called');
    const ID = req.params[0].ID;
    console.log('EventID', ID);   
    const { cancelReason } = req.data;
    console.log(cancelReason);
      const event = await SELECT.one.from(Events).where({ ID });
    await UPDATE(Events).set({status: 'Cancelled',cancelReason: cancelReason}).where({ ID });

    const registrations = await SELECT.from(Registrations).where({ event_ID: ID });
    await UPDATE(Registrations).set({status: 'Cancelled'}).where({ event_ID: ID });

    await UPDATE(SessionPreferences).set({status: 'Cancelled'}).where({registration_ID: {in: registrations.map(r => r.ID)}});

//log entry
    const notifications = registrations.map(reg => ({
        registration_ID : reg.ID,
        employee_employeeId : reg.employee_employeeId,
        message         : `Event ${event.title} has been cancelled`,
        type            : 'EVENT_CANCELLED',
        createdAt       : new Date(),
        event_ID : ID
    }));

    // Insert notifications
    if (notifications.length > 0) {
        await INSERT.into(Notifications).entries(notifications);
    }

    req.info({
        message: `Event cancelled successfully. ${registrations.length} registrations updated`
    });

});
 this.on('getCapacityStatus', 'Events', async (req) => {

        const eventID = req.params[0].ID;
        const event = await SELECT.one.from(Events).where({ ID: eventID });
        if (!event) {
            return req.error(404, 'Event not found');
        }
        
        const registeredResult = await SELECT.one.from(Registrations).columns('count(*) as count')
            .where({event_ID: eventID,status: 'Confirmed'});

        const waitlistedResult = await SELECT.one.from(Registrations).columns('count(*) as count')
            .where({event_ID: eventID,status: 'Waitlisted'});
            const registeredCount = registeredResult.count || 0;
            const waitlistedCount = waitlistedResult.count || 0;
        console.log(registeredCount);
        console.log(waitlistedCount);
        const availableSlots = event.maxCapacity- event.currentRegistration;
       req.info({
    message:
        `Registered Count: ${registeredCount},
         Waitlisted Count: ${waitlistedCount},
         Available Slots: ${availableSlots}`
});
        return {
            registeredCount,
            waitlistedCount,
            availableSlots
        };
    });

//     this.on('READ', 'CapacityChart', async (req) => {

//     const eventID = req.params?.[0]?.ID;

//     if (!eventID) return [];

//     // IMPORTANT:
//     // Read from draft context automatically
//     const event = await SELECT.one(req.subject);

//     if (!event) return [];

//     const registeredResult = await SELECT.one
//         .from(Registrations)
//         .columns('count(*) as count')
//         .where({
//             event_ID: eventID,
//             status: 'Confirmed'
//         });

//     const waitlistedResult = await SELECT.one
//         .from(Registrations)
//         .columns('count(*) as count')
//         .where({
//             event_ID: eventID,
//             status: 'Waitlisted'
//         });

//     const registeredCount =
//         registeredResult.count || 0;

//     const waitlistedCount =
//         waitlistedResult.count || 0;

//     const availableSlots =
//         event.maxCapacity -
//         event.currentRegistration;

//     return [
//         {
//             ID : eventID,
//             status : 'Registered',
//             count : registeredCount
//         },
//         {
//             ID : eventID,
//             status : 'Waitlisted',
//             count : waitlistedCount
//         },
//         {
//             ID : eventID,
//             status : 'Available Slots',
//             count : availableSlots
//         }
//     ];
// });




    this.on('closeRegistration', async (req) => {
        const ID = req.params[0].ID;
        await UPDATE(Events).set({status: 'RegistrationClosed'}).where({ID});
req.info({message: 'Registration is CLosed!'});
});

});