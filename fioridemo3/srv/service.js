const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const { Flowers,Orders} = this.entities;


    // ==========================================
    // AFTER READ - STATUS CRITICALITY FORMATTER
    // ==========================================
    this.after('READ', Flowers, (flowers) => {

        const items = Array.isArray(flowers) ? flowers : [flowers];

        items.forEach(flower => {
            if (!flower) return;

            switch (flower.status) {
                case 'Available':
                    flower.statusCriticality = 3; // Green
                    break;

                case 'LowStock':
                    flower.statusCriticality = 2; // Orange
                    break;

                case 'OutOfStock':
                    flower.statusCriticality = 1; // Red
                    break;

                default:
                    flower.statusCriticality = 0;
            }
        });
    });

    // ==========================================
    // BOUND ACTION: MARK OUT OF STOCK
    // ==========================================
    this.on('markAsOutOfStock', async (req) => {

        const ID = req.params[0].ID;

        await UPDATE(Flowers)
            .set({
                status: 'OutOfStock',
                quantity: 0
            })
            .where({ ID });
req.info({
        message: 'Flower marked as Out Of Stock successfully!'
    });

     //return `Flower marked as Out Of Stock`;
    });

    // ==========================================
    // BOUND ACTION: APPLY DISCOUNT
    // ==========================================
    this.on('applyDiscount', async (req) => {
         const ID = req.params[0].ID;
        const { discount } = req.data;

        await UPDATE(Flowers)
            .set({
                discountPercent: discount
            })
            .where({ ID });
req.info({
        message: 'Discount applied successfully!'
    });

       // return `Discount applied successfully`;
    });

     this.on('restockFlower', async (req) => {
        const ID = req.params[0].ID;
        const { quantity } = req.data;

        const flower = await SELECT.one.from(Flowers).where({ ID});
        const stock = flower.quantity;
        let newStatus = 'Available';
        const newQuantity = stock + quantity;
console.log(newQuantity);
        if (newQuantity === 0) {
            newStatus = 'OutOfStock';
        } else if (newQuantity < 10) {
            newStatus = 'LowStock';
        }

        await UPDATE(Flowers)
            .set({
                quantity: newQuantity,
                status: newStatus
            })
            .where({ID});
        if(newQuantity){
            req.warn('stock is low!!!!');
            
        }
req.info({
        message: 'Flower reStock successfully!'
    });

      //  return `Flower restocked successfully`;
    });

    // ==========================================
    // UNBOUND ACTION: INVENTORY REPORT
    // ==========================================
    this.on('generateInventoryReport', async () => {

        const flowers = await SELECT.from(Flowers);

        return {
            totalFlowers: flowers.length,
            availableFlowers: flowers.filter(f => f.status === 'Available').length,
            lowStockFlowers: flowers.filter(f => f.status === 'LowStock').length,
            outOfStockFlowers: flowers.filter(f => f.status === 'OutOfStock').length
        };
    });

    // ==========================================
    // UNBOUND ACTION: BULK DISCOUNT
    // ==========================================
    this.on('bulkSeasonalDiscount', async (req) => {

        const { percent } = req.data;

        await UPDATE(Flowers)
            .set({
                discountPercent: percent
            })
            .where({
                isSeasonal: true
            });

        return `Bulk seasonal discount applied`;
    });

    // ==========================================
    // FUNCTION: CALCULATE FLOWER VALUE
    // ==========================================
    this.on('calculateFlowerValue', async (req) => {

        const { flowerID } = req.data;

        const flower = await SELECT.one.from(Flowers).where({ id: flowerID });

        if (!flower) return 0;

        return flower.quantity * flower.cost;
    });

this.after('READ', Orders, (orders) => {

    const items = Array.isArray(orders) ? orders : [orders];

    items.forEach(order => {

        switch (order.deliveryStatus) {

            case 'Delivered':
                order.deliveryCriticality = 3;
                break;

            case 'Pending':
                order.deliveryCriticality = 2;
                break;

            case 'Cancelled':
                order.deliveryCriticality = 1;
                break;

            default:
                order.deliveryCriticality = 0;
        }
    });
});
this.on('markAsDelivered', async (req) => {
    const ID = req.params[1].ID;
    console.log('orderid',ID);
    await UPDATE(Orders).set({deliveryStatus: 'Delivered'}).where({ ID });

});
this.on('cancelOrder', async (req) => {
    const ID = req.params[1].ID;
    await UPDATE(Orders)
        .set({
            deliveryStatus: 'Cancelled'
        })
        .where({ ID });

});
this.on('markPaymentReceived', async (req) => {
    const ID = req.params[1].ID;
    await UPDATE(Orders)
        .set({
            paymentStatus: 'Paid'
        })
        .where({ ID });

});
this.on('calculateTotalRevenue', async () => {

    const orders = await SELECT.from(Orders);

    const revenue = orders.reduce((sum, order) => {
        return sum + Number(order.totalAmount);
    }, 0);

    return revenue;
});
this.on('getPendingOrders', async () => {

    return await SELECT.from(Orders)
        .where({
            deliveryStatus: 'Pending'
        });

});

});