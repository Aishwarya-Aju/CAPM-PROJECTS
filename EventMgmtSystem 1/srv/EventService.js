
// EVENT SERVICE :
// ENTITY : EVENTS ,VENUE,SESSIONS
// ACTION : PublishEvent(eventid) - create a event
//          Cancel Event (event id,reason) - cancel the event with reason
//          CloseRegistration(eventid) - set status of event as closed.
// Function : getCapacityStatus(eventID)  - get the MaxCapacity from event

const cds = require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');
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
                    data.statusCriticality = 1; // Red
                    break;

                default:
                    data.statusCriticality = 0;
            }
        });
    });

    
 this.on('createEvent', async (req) => {
        const {
            eventCode,
            title,
            description,
            eventType,
            startDatetime,
            endDatetime,
            venue_ID,
            maxCapacity,
            organizer_ID
        } = req.data;
  const allowedEventType = ['Conference','Training','Workshop','Seminar'];

    if (!allowedEventType.includes(eventType)) {
        return req.error(400,
            `Invalid EventType value: ${eventType}`
        );
    }
        // Validation
        if (startDatetime >= endDatetime) {
            return req.error(400, 'End date must be greater than start date');
        }

        if (maxCapacity <= 0) {
            return req.error(400, 'Capacity must be greater than 0');
        }

        // Check duplicate eventCode
        const existingEvent = await SELECT.one.from(Events).where({
            eventCode: eventCode
        });

        if (existingEvent) {
            return req.error(400, 'Event code already exists');
        }

        // Insert Event
        const newEvent = {
            eventCode,
            title,
            description,
            eventType,
            startDatetime,
            endDatetime,
            venue_ID,
            maxCapacity,
            organizer_ID,
            status: 'Draft',
            currentRegistration: 0
        };

        await INSERT.into(Events).entries(newEvent);

        const data = await SELECT.one.from(Events).where({
            eventCode: eventCode
        });
     req.info({message: `Event Created ${data.ID}`});
    });
 this.on('createSession', async (req) => {
        const ID  =req.params[0].ID;
        console.log(ID);
        const {sessionCode,title,speaker,startDatetime,endDatetime,roomNo,maxAttendees
        } = req.data;
     // const event = await SELECT.one.from(Events).where({ID})
        // Validation
        if (startDatetime >= endDatetime) {
            return req.error(400, 'End date must be greater than start date');
        }

        if (maxAttendees <= 0) {
            return req.error(400, 'Attendees must be greater than 0');
        }

        // Check duplicate eventCode
        const existingSession = await SELECT.one.from(Sessions).where({
            sessionCode : sessionCode
        });

        if (existingSession) {
            return req.error(400, 'The Session code already exists');
        }

        // Insert Event
        const newSession= {event_ID:ID,sessionCode,title,speaker,startDatetime,endDatetime,roomNo,maxAttendees
            
        };
        await INSERT.into(Sessions).entries(newSession);
           req.info({message: `Event Session Created`});
    });


this.on('publishEvent', async (req) => {
        const ID = req.params[0].ID;
        await UPDATE(Events).set({status: 'Published'}).where({ ID });
req.info({ message: 'Updated successfully!'});
});
this.on('cancelEvent', async (req) => {
  console.log('Cancel button clicked and function called');
    const ID = req.params[0].ID;
    console.log('EventID', ID);
    

    const { cancelReason } = req.data;
    console.log(cancelReason);

    // Fetch event
    const event = await SELECT.one.from(Events).where({ ID });

    // Cancel event
    await UPDATE(Events)
        .set({
            status: 'Cancelled',
            cancelReason: cancelReason
        })
        .where({ ID });

    // Fetch all registrations
    const registrations = await SELECT
        .from(Registrations)
        .where({ event_ID: ID });

    // Bulk cancel registrations
    await UPDATE(Registrations)
        .set({
            status: 'Cancelled'
        })
        .where({ event_ID: ID });

    // Cancel session preferences
    await UPDATE(SessionPreferences)
        .set({
            status: 'Cancelled'
        })
        .where({
            registration_ID: {
                in: registrations.map(r => r.ID)
            }
        });

    // Create notification logs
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
        // Event Details
        const event = await SELECT.one.from(Events).where({ ID: eventID });
        if (!event) {
            return req.error(404, 'Event not found');
        }
        // Confirmed registrations
        const registeredResult = await SELECT.one.from(Registrations).columns('count(*) as count')
            .where({
                event_ID: eventID,
                status: 'Confirmed'
            });

        // Waitlisted registrations
        const waitlistedResult = await SELECT.one
            .from(Registrations)
            .columns('count(*) as count')
            .where({
                event_ID: eventID,
                status: 'Waitlisted'
            });
    console.log(registeredResult);
    console.log(waitlistedResult);
        const registeredCount = registeredResult.count || 1;
        const waitlistedCount = waitlistedResult.count || 2;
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
            availableSlots:event.maxCapacity - registeredCount
        };
    });
    
    this.on('closeRegistration', async (req) => {
        const ID = req.params[0].ID;
        await UPDATE(Events).set({status: 'RegistrationClosed'}).where({ID});
req.info({message: 'Registration is CLosed!'});
});

});