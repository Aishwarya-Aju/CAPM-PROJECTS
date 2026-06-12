namespace ff;

using { cuid} from '@sap/cds/common';
// entity Category1 {
//   key  category1 :String enum {
//     Decorative;Garden;Premium;Fragrance;Eco;Sacred;Medicinal;
// };@assert.format.range:['Decorative','Garden','Premium','Fragrance','Eco','Sacred','Medicinal'];

entity Flowers : cuid {
    flowerName        : String(100); 
    scientificName    : String(150);
    category          : String(100);
    color             : String(30);
    quantity          : Integer;
    cost              : Decimal(10,2);
    status            : String(20); // Available, LowStock, OutOfStock
    rating            : Decimal(2,1);
    supplierType      : String(30); // Local / International
    imageUrl          : String(500);
    harvestDate       : Date;
    expiryDate        : Date;
    isSeasonal        : Boolean default false;
    discountPercent   : Decimal(5,2);

    shop              : Association to Shops;
    orders            : Composition of many Orders on orders.flower = $self;
}

entity Shops : cuid {
    shopname          : String(100);
    ownerName         : String(100);
    website           : String(255);
    phone             : String(20);
    email             : String(100);
    location          : String(150);
    country           : String(50);
    rating            : Decimal(2,1);

    flowers           : Association to many Flowers on flowers.shop = $self;
}

entity Orders : cuid {
    customerName      : String(100);
    orderDate         : DateTime;
    quantityOrdered   : Integer;
    totalAmount       : Decimal(12,2);
    deliveryStatus    : String(30); // Pending, Delivered, Cancelled
    paymentStatus     : String(30); // Paid, Unpaid
        File        : LargeBinary
     @Core.MediaType:filetype;
        filetype   : String;
        filename    : String;
    flower            : Association to Flowers;
}