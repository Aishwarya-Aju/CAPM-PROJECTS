const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const { Products } = this.entities;
    const db = await cds.connect.to('db');

    // Criticality Logic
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

    // Bound Action
    this.on('markAsOutOfStock', async (req) => {

        try {

            const productID = req.params[0].ID;

            if (!productID) {
                return req.error(400, 'Product ID is missing');
            }

            await db.run(
                UPDATE('df.Products')
                    .set({ status: 'Out of Stock' })
                    .where({ ID: productID })
            );

            return {
                message: `Product ${productID} marked as Out of Stock`
            };

        } catch (error) {

            console.error("Action Error:", error);

            return req.error(500, 'Failed to update product status');

        }

    });

});