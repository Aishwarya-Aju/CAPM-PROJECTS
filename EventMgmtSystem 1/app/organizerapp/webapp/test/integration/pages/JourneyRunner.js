sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ems/organizerapp/test/integration/pages/EventsList",
	"ems/organizerapp/test/integration/pages/EventsObjectPage"
], function (JourneyRunner, EventsList, EventsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ems/organizerapp') + '/test/flp.html#app-preview',
        pages: {
			onTheEventsList: EventsList,
			onTheEventsObjectPage: EventsObjectPage
        },
        async: true
    });

    return runner;
});

