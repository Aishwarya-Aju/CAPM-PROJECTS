const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const { Registrations } = this.entities;
    const { Events } = cds.entities('cem');

    /**
     * Register Employee
     */
    this.on('register', async (req) => {
        const { eventID, employeeID } = req.data;

        const event = await SELECT.one.from(Events).where({ ID: eventID });

        if (!event) req.error(404, 'Event not found');

        if (event.status !== 'Published') {
            req.error(400, 'Event is not open for registration');
        }

        // Prevent duplicate registration
        const existing = await SELECT.one.from(Registrations).where({
            event_ID: eventID,
            employee_ID: employeeID
        });

        if (existing && existing.status !== 'Cancelled') {
            req.error(400, 'Employee already registered');
        }

        // Count confirmed seats
        const confirmed = await SELECT.from(Registrations).where({
            event_ID: eventID,
            status: 'Confirmed'
        });

        let regStatus = 'Confirmed';

        if (confirmed.length >= event.maxCapacity) {
            regStatus = 'Waitlisted';
        }

        await INSERT.into(Registrations).entries({
            event_ID: eventID,
            employee_ID: employeeID,
            registrationDate: new Date(),
            status: regStatus
        });

        return `Registration successful: ${regStatus}`;
    });

    /**
     * Cancel Registration
     */
    this.on('cancelRegistration', async (req) => {
        const { regID } = req.data;

        const registration = await SELECT.one.from(Registrations)
            .where({ ID: regID });

        if (!registration) req.error(404, 'Registration not found');

        await UPDATE(Registrations)
            .set({ status: 'Cancelled' })
            .where({ ID: regID });

        return `Registration cancelled successfully`;
    });

    /**
     * Promote Waitlisted Employee
     */
    this.on('promoteFromWaitlist', async (req) => {
        const { eventID } = req.data;

        const event = await SELECT.one.from(Events).where({ ID: eventID });

        if (!event) req.error(404, 'Event not found');

        const confirmed = await SELECT.from(Registrations).where({
            event_ID: eventID,
            status: 'Confirmed'
        });

        if (confirmed.length >= event.maxCapacity) {
            return `No available seats`;
        }

        const nextWaitlisted = await SELECT.one.from(Registrations)
            .where({
                event_ID: eventID,
                status: 'Waitlisted'
            })
            .orderBy('registrationDate asc');

        if (!nextWaitlisted) {
            return `No waitlisted employees`;
        }

        await UPDATE(Registrations)
            .set({ status: 'Confirmed' })
            .where({ ID: nextWaitlisted.ID });

        return `Waitlisted employee promoted successfully`;
    });

});