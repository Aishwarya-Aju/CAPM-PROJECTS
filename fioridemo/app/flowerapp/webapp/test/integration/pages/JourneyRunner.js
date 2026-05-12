sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ff/flowerapp/test/integration/pages/flowersList",
	"ff/flowerapp/test/integration/pages/flowersObjectPage"
], function (JourneyRunner, flowersList, flowersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ff/flowerapp') + '/test/flp.html#app-preview',
        pages: {
			onTheflowersList: flowersList,
			onTheflowersObjectPage: flowersObjectPage
        },
        async: true
    });

    return runner;
});

