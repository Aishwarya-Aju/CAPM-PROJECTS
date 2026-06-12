sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ems/employeeportal/test/integration/pages/EventsList",
	"ems/employeeportal/test/integration/pages/EventsObjectPage",
	"ems/employeeportal/test/integration/pages/RegistrationsObjectPage"
], function (JourneyRunner, EventsList, EventsObjectPage, RegistrationsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ems/employeeportal') + '/test/flp.html#app-preview',
        pages: {
			onTheEventsList: EventsList,
			onTheEventsObjectPage: EventsObjectPage,
			onTheRegistrationsObjectPage: RegistrationsObjectPage
        },
        async: true
    });

    return runner;
});

