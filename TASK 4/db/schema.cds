namespace vms.db;
entity Vehicles{
    key vehicleID : String;
    modelName:String;
    previousPrice:Decimal(10,2) default '0';
    currentPrice:Decimal(10,2);
    Status:String default 'Pending';
    state:String;
    createdBy: String;
    dealer:Association to many VehicleDealers on dealer.vehicle =$self;
    orders: Association to many Orders on orders.vehicle = $self;
    warranty: composition of one Warranty on warranty.vehicle =$self;
}

entity Dealers{
    key dealerID : String;
    dealerName:String;
    location:String;
    state: String;
    vehicles:Association to many VehicleDealers on vehicles.dealer =$self;
}

entity VehicleDealers{
    key vehicle : Association to Vehicles;
    key dealer : Association to Dealers;
}
entity Orders{
    key orderID: String;
    quantity:Integer;
    dateOfPurchase: Date;
    customerID :String;
    vehicle: Association to one Vehicles;
    customer: Association to one Customer on customer.customerID = customerID;
}

entity StockDetails{
  key stockID : String;
    vehicles: Association to one Vehicles;
    inStock : Integer;
    location:String;
}

entity Customer{
   key customerID: String;
    customerName: String;
    address: String;
    phone: String;
    orders : Association to many Orders on orders.customer=$self;
}
entity Warranty{
    key warrantyId:String;
    vehicle : Association to one Vehicles;
    freewarrantyperiod: Integer default 5;

}
entity  VehicleIdView as select from Vehicles{
    vehicleID 
};
entity StateListView as select from Vehicles {
    key state as state
}; 
entity SalesReport as select from Orders{
    key vehicle as vehicle,
    count(quantity) as OrderCount : Integer,
    sum(quantity) as TotalSold : Integer
}group by vehicle;