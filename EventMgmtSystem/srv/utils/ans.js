const { executeHttpRequest } = require('@sap-cloud-sdk/http-client');

async function notify(name, eventName) {

    await executeHttpRequest(
        {
            destinationName: 'alertDestination'
        },
        {
            method: 'POST',
            url: '/cf/producer/v1/resource-events',
            data: {
                eventType: "custom.myapp.alert",
                severity: "INFO",
                subject: "Event Booking Status",
                body: `Hi ${name}, one candidate is registered for your event ${eventName}`,
                category: "ALERT",

                resource: {
                    resourceName: "EventMgmtSystem",
                    resourceType: "Application",
                    resourceInstance: "1",
                    tags: {
                        "ans:correlationId": "30118",
                        "ans:status": "CREATE_OR_UPDATE"
                    }
                }
            }
        }
    );
}

module.exports = { notify };