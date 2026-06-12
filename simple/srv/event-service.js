const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const { Events } = this.entities;
    const { Registrations } = cds.entities('cem');

    /**
     * Publish Event
     */
    this.on('publishEvent', async (req) => {
        const { eventID } = req.data;

        const event = await SELECT.one.from(Events).where({ ID: eventID });

        if (!event) req.error(404, 'Event not found');

        if (event.status === 'Published') {
            return `Event already published`;
        }

        await UPDATE(Events)
            .set({ status: 'Published' })
            .where({ ID: eventID });

        return `Event published successfully`;
    });

    /**
     * Cancel Event
     */
    this.on('cancelEvent', async (req) => {
        const { eventID, reason } = req.data;

        const event = await SELECT.one.from(Events).where({ ID: eventID });

        if (!event) req.error(404, 'Event not found');

        await UPDATE(Events)
            .set({ status: 'Cancelled' })
            .where({ ID: eventID });

        await UPDATE(Registrations)
            .set({ status: 'Cancelled' })
            .where({ event_ID: eventID });

        return `Event cancelled successfully. Reason: ${reason}`;
    });

    /**
     * Close Registration
     */
    this.on('closeRegistration', async (req) => {
        const { eventID } = req.data;

        const event = await SELECT.one.from(Events).where({ ID: eventID });

        if (!event) req.error(404, 'Event not found');

        await UPDATE(Events)
            .set({ status: 'RegistrationClosed' })
            .where({ ID: eventID });

        return `Registration closed successfully`;
    });

    /**
     * Capacity Status
     */
    this.on('getCapacityStatus', async (req) => {
        const { eventID } = req.data;

        const event = await SELECT.one.from(Events).where({ ID: eventID });

        if (!event) req.error(404, 'Event not found');

        const confirmed = await SELECT.from(Registrations)
            .where({
                event_ID: eventID,
                status: 'Confirmed'
            });

        const waitlisted = await SELECT.from(Registrations)
            .where({
                event_ID: eventID,
                status: 'Waitlisted'
            });

        return JSON.stringify({
            maxCapacity: event.maxCapacity,
            confirmed: confirmed.length,
            waitlisted: waitlisted.length,
            availableSeats: event.maxCapacity - confirmed.length
        });
    });

});