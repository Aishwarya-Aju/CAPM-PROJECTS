sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ff/flowershop/test/integration/pages/FlowersList",
	"ff/flowershop/test/integration/pages/FlowersObjectPage"
], function (JourneyRunner, FlowersList, FlowersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ff/flowershop') + '/test/flp.html#app-preview',
        pages: {
			onTheFlowersList: FlowersList,
			onTheFlowersObjectPage: FlowersObjectPage
        },
        async: true
    });

    return runner;
});

