namespace dd;
entity Chocolates{
    key Id : Integer;
    name: String;
    price:Decimal(10,3);
    stock :Integer;
    brand: Association to Brand on brand.choco = $self;
}
entity Brand {
    key id : String;
    name: String;
    flavour: String;
    choco : Association to Chocolates;
}
