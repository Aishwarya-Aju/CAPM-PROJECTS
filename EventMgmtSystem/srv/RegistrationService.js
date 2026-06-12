const cds = require('@sap/cds');
const { notify } = require('./utils/ans');
module.exports = cds.service.impl(function () {
    const { Events, Sessions, Registrations, SessionPreferences, EventFeedback } = this.entities;

 this.after('READ', Events, (data) => {
    
    const events = Array.isArray(data) ? data: [data];

    for (const event of events) {
        console.log("eventmaax",event.maxCapacity);
        console.log("eventcurrent",event.currentRegistration);
        event.availableSlots = event.maxCapacity - event.currentRegistration;
       console.log(event.availableSlots);
        if (event.currentRegistration >= event.maxCapacity) {
            event.capacityStatus = 'Full';
            event.statusCriticality = 1;
        } else if (event.currentRegistration >= event.maxCapacity * 0.8) {
            event.capacityStatus = 'Filling Fast';
            event.statusCriticality = 2;
        } else {
            event.capacityStatus = 'Available';
            event.statusCriticality = 3;
        }
    }
});  

this.before('READ', Registrations, async (req) => {
    // if (!req.user) {
    //     return req.reject(401, 'Unauthorized');
    // }

    // if (req.user.is('Organizer')) {
    //     return;
    // }

   // const loggedInUser = req.user.id;
   const loggedInUser = "ram";

    const employee = await SELECT.one
        .from('Employees')
        .where({ name: loggedInUser });

    if (!employee) {
        return req.reject(403, 'Employee not found');
    }

    req.query.where({
        employee_employeeId: employee.employeeId
    });

});

    function generateRegistrationCode() {
        return 'REG' + Math.floor(100000 + Math.random() * 900000);
    }
this.on('register', 'Sessions', async (req) => {

    const registrationID = cds.utils.uuid();
    const registrationCode = generateRegistrationCode();

    const eventID = req.params[0].ID;
    const session_ID = req.params[1].ID;
    const { employeeId } = req.data;

    const event = await SELECT.one.from(Events).where({ ID: eventID });

    //console.log("eventdate",event.endDatetime);
    if (new Date(event.endDatetime) < new Date()) {
        return req.error(400, 'Sorry!!! Event has already ended');
    }
    if (!event)
        return req.error(404, 'Event not found');

    if (event.status === 'RegistrationClosed')
        return req.error(400, 'Sorry!!! Registration Closed');

    if (event.status !== 'Published')
        return req.error(400, 'Registration is not open');
let eventstatus ='Confirmed';
    if (event.currentRegistration>= event.maxCapacity)
    {
         eventstatus ="Waitlisted";
    }
    
    let registration = await SELECT.one.from(Registrations).where({
        event_ID: eventID,
        employee_employeeId: employeeId
    });
    
    if (!registration) {
    
        await INSERT.into(Registrations).entries({
            ID: registrationID,
            registrationCode,
            event_ID: eventID,
            employee_employeeId: employeeId,
            registrationDate: new Date(),
            status: eventstatus
        });

        registration = {
            ID: registrationID,
            registrationCode
        };

        await UPDATE(Events).set({currentRegistration: event.currentRegistration + 1})
            .where({ ID: eventID });
    }

    const existingSession = await SELECT.one.from(SessionPreferences).where({
        registration_ID: registration.ID,
        session_ID: session_ID
    });

    if (existingSession)
        return req.error(400, 'Already registered for this session');

    const session = await SELECT.one.from(Sessions).where({
        ID: session_ID
    });

    let sessionStatus = 'Confirmed';
    if (session.currentAttendees >= session.maxAttendees) {
        sessionStatus = 'Waitlisted';
    } else {
        await UPDATE(Sessions)
            .set({
                currentAttendees: session.currentAttendees + 1
            })
            .where({ ID: session_ID });
    }
    await INSERT.into(SessionPreferences).entries({
        registration_ID: registration.ID,
        session_ID: session_ID,
        preferenceRank: 1,
        status: sessionStatus,
        createdAt:new Date()
    });

await notify(
    "Aishwarya",
    event.title
);
    req.info({
        message: `Registered Successfully | Code: ${registration.registrationCode} | Session Status: ${sessionStatus}`
    });
   
});


async function promoteFromWaitlist(entityType, referenceId) {
console.log("promotefromwaitlist function is called");
    if (entityType === 'event') {
      //  console.log("Event Promotion");
        const waitlistedEvent = await SELECT.one.from(Registrations).where({event_ID: referenceId,status: 'Waitlisted'})
            .orderBy('createdAt asc');
        if (waitlistedEvent) {
            await UPDATE(Registrations).set({ status: 'Confirmed' }).where({ ID: waitlistedEvent.ID });
            const updatedEvent = await SELECT.one.from(Events).where({ ID: referenceId });

            await UPDATE(Events).set({currentRegistration:updatedEvent.currentRegistration + 1}).where({ ID: referenceId });
        }
    }
    if (entityType === 'session') {
       //console.log("session promotion happening");
        const waitlistedSession = await SELECT.one.from(SessionPreferences).where({
                session_ID: referenceId,
                status: 'Waitlisted'
            })
            .orderBy('createdAt asc');

        if (waitlistedSession) {
            await UPDATE(SessionPreferences).set({ status: 'Confirmed' }).where({
                    registration_ID: waitlistedSession.registration_ID,
                    session_ID: waitlistedSession.session_ID
                });

            const updatedSession = await SELECT.one.from(Sessions).where({ ID: referenceId });

            await UPDATE(Sessions).set({currentAttendees:updatedSession.currentAttendees + 1})
                .where({ ID: referenceId });
        }
    }
}


this.on('cancelRegistration', 'Registrations', async (req) => {

    const registrationCode = req.data.registrationCode;
    // Get registration
    const registration = await SELECT.one.from(Registrations).where({ registrationCode });

    if (!registration)
        return req.error(404, 'Registration not found');

    if (registration.status === 'Cancelled')
        return req.error(400, 'Registration already cancelled');

    await UPDATE(Registrations).set({ status: 'Cancelled' }).where({ registrationCode });

    const preferences = await SELECT.from(SessionPreferences).where({registration_ID: registration.ID});

    for (const pref of preferences) {

        await UPDATE(SessionPreferences).set({ status: 'Cancelled' }).where({registration_ID: registration.ID,session_ID: pref.session_ID});

        const session = await SELECT.one.from(Sessions).where({ ID: pref.session_ID });

        if ( pref.status === 'Confirmed' && session.currentAttendees > 0) {

            await UPDATE(Sessions).set({
                    currentAttendees:
                        session.currentAttendees - 1
                })
                .where({ ID: pref.session_ID });

            await promoteFromWaitlist('session',pref.session_ID);
        }
    }

    const event = await SELECT.one
        .from(Events)
        .where({
            ID: registration.event_ID
        });

    if (event.currentRegistration > 0) {

        await UPDATE(Events)
            .set({
                currentRegistration:
                    event.currentRegistration - 1
            })
            .where({
                ID: registration.event_ID
            });

        // Promote event waitlisted user
        await promoteFromWaitlist( 'event',registration.event_ID);
    }

    req.info({
        message:
            `Registration Cancelled Successfully | Code: ${registration.registrationCode}`
    });
});



this.before('SubmitFeedback', 'Registrations', async (req) => {
    const registrationID = req.params[1].ID;
    // Get registration
    const registration = await SELECT.one
        .from(Registrations)
        .where({ ID: registrationID });

    // if (!registration) {
    //     return req.error(404, 'Registration not found');
    // }

    const event = await SELECT.one
        .from(Events)
        .where({ ID: registration.event_ID });

    if (!event) {
        return req.error(404, 'Event not found');
    }

    const currentDate = new Date();
    const eventEndDate = new Date(event.endDatetime);

    if (currentDate < eventEndDate) {
        return req.error(
            400,
            'Feedback can only be submitted after the event is completed'
        );
    }

});
 //----------------------feedback
this.on('SubmitFeedback', 'Registrations', async (req) => {

    const registrationID = req.params[1].ID;

    const {
        overallRating,
        contentRating,
        speakerRating,
        comments
    } = req.data;

    // Get registration details
    const registration = await SELECT.one
        .from(Registrations)
        .where({ ID: registrationID });

    if (!registration) {
        return req.error(404, 'Registration not found');
    }

    // Prevent duplicate feedback
    const existingFeedback = await SELECT.one
        .from(EventFeedback)
        .where({
            registration_ID: registrationID
        });

    if (existingFeedback) {
        return req.error(400, 'Feedback already submitted');
    }

    const feedback = {
        overallRating,
        contentRating,
        speakerRating,
        comments,
        registration_ID: registrationID,
        event_ID: registration.event_ID,
    
    };

    await INSERT.into(EventFeedback).entries(feedback);

    req.info('Feedback Submitted Successfully');

    return feedback;

});
});