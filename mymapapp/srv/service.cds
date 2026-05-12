namespace map;
type Location{
    name:String;
    latitude:String;
    longitude:String;
}
type Address{
    pincode:String;
    line1: String;
    latitude:String;
    longitude:String;
}
type citylist{
    cityname :String;
    latitude:String;
    longitude: String;
}
service MapService {
    function getLocationbycity(city: String) returns Location;
    function getLocationbypincode(pincode:String) returns Address;
    function getDistrictList(state:String) returns array of citylist;
    function getCitiesList(district:String)returns array of citylist;
}