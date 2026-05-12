using { ff as db } from '../db/schema';

service CatalogService {
    
    @odata.draft.enabled
    @cds.redirection.target
    entity Flowers as projection on db.Flowers {
        *,
        null as statusCriticality : Integer
    }
    actions {
    action markAsOutOfStock();
    action applyDiscount(discount : Decimal(5,2));
    action restockFlower(quantity : Integer);
    }

    entity Shops as projection on db.Shops;

    entity Orders as projection on db.Orders {
        *,
        null as deliveryCriticality : Integer
    }actions {
    action markAsDelivered();
    action cancelOrder();
    action markPaymentReceived();
};
    action generateInventoryReport();
    action bulkSeasonalDiscount(percent : Decimal(5,2));
    function calculateFlowerValue(flowerID : UUID) returns Decimal(12,2);
    function getTopSellingFlowers() returns array of Flowers;
    function calculateTotalRevenue() returns Decimal(15,2);
    function getPendingOrders() returns array of Orders;
}
