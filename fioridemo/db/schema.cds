namespace ff;
entity flowers{
    key id : UUID;
    flowerName: String;
    quantity : Integer;
    cost : Decimal(10,2);
    imageUrl : String(255);
}