sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"dd/chocoapp/test/integration/pages/ChocolatesList",
	"dd/chocoapp/test/integration/pages/ChocolatesObjectPage"
], function (JourneyRunner, ChocolatesList, ChocolatesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('dd/chocoapp') + '/test/flp.html#app-preview',
        pages: {
			onTheChocolatesList: ChocolatesList,
			onTheChocolatesObjectPage: ChocolatesObjectPage
        },
        async: true
    });

    return runner;
});

