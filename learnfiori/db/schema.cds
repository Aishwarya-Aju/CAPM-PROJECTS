namespace my.company;

using { managed } from '@sap/cds/common';

entity Products : managed {
    key ID          : UUID;
    productName     : String(100);
    category        : String(50);
    price           : Decimal(10,2);
    stock           : Integer;
    status          : String(20);
    supplier        : Association to Suppliers;
}

entity Suppliers : managed {
    key ID          : UUID;
    supplierName    : String(100);
    city            : String(50);
}