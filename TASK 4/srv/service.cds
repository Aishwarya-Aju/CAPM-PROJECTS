namespace vms.srv;
using { vms.db as mydb} from '../db/schema';

service vmsapi{
    @cds.redirection.target
    entity Vehicles as projection on mydb.Vehicles;
    entity Dealers as projection on mydb.Dealers;
    @cds.redirection.target
    entity Orders as projection on mydb.Orders;
    entity StockDetails as projection on mydb.StockDetails;
    entity Warranty as projection on mydb.Warranty;
    entity Customer as projection on mydb.Customer;
    entity VehicleIdView as projection on mydb.VehicleIdView;
    entity StateListView as projection on mydb.StateListView;
    entity VehicleDealers as projection on mydb.VehicleDealers;
   entity SalesReport as projection on mydb.SalesReport;
 // function getdata(name: String) returns Array of String;
  // action approveVehicle(vehicleID:String) returns String;     //task 2
 // function getTotalOrderValue(vehicleID:String) returns Decimal(10,5); //task 2
}
