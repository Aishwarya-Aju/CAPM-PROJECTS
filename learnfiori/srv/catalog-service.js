const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const { Products } = this.entities;

    this.after('READ', Products, (products) => {

        const items = Array.isArray(products) ? products : [products];

        items.forEach(product => {

            if (!product) return;

            switch (product.status) {
                case 'Available':
                    product.statusCriticality = 3;
                    break;

                case 'Low Stock':
                    product.statusCriticality = 2;
                    break;

                case 'Out of Stock':
                    product.statusCriticality = 1;
                    break;

                default:
                    product.statusCriticality = 0;
            }
        });
    });

});