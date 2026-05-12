namespace df;
entity Categories {
    key ID          : UUID;
    name            : String(100);
}

entity Suppliers {
    key ID          : UUID;
    supplierName    : String(100);
    city            : String(100);
}

entity Products {
    key ID          : UUID;
    productName     : String(150);
    description     : String(500);
    price           : Decimal(10,2);
    stock           : Integer;
    status          : String(20);
    category        : Association to Categories;
    supplier        : Association to Suppliers;
}