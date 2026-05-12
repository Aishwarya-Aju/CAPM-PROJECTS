namespace map.srv;
Type Location{
    name : String;
    latitude: String;
    longitude:String;
}
service mymap{
    function getLocation(query:String) returns Location;
}