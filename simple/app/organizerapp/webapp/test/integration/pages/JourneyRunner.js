sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"cem/organizerapp/test/integration/pages/EventsList",
	"cem/organizerapp/test/integration/pages/EventsObjectPage"
], function (JourneyRunner, EventsList, EventsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('cem/organizerapp') + '/test/flp.html#app-preview',
        pages: {
			onTheEventsList: EventsList,
			onTheEventsObjectPage: EventsObjectPage
        },
        async: true
    });

    return runner;
});

