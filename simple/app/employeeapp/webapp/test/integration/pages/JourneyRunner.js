sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"cem/employeeapp/test/integration/pages/RegistrationsList",
	"cem/employeeapp/test/integration/pages/RegistrationsObjectPage"
], function (JourneyRunner, RegistrationsList, RegistrationsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('cem/employeeapp') + '/test/flp.html#app-preview',
        pages: {
			onTheRegistrationsList: RegistrationsList,
			onTheRegistrationsObjectPage: RegistrationsObjectPage
        },
        async: true
    });

    return runner;
});

