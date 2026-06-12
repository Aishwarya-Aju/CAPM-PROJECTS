using { dd as db} from  '../db/schema';
service myapi {
    @odata.draft.enabled
    entity Chocolates as projection on db.Chocolates actions {
        action addStock(stock : Integer);
        function viewall(ID : String) returns String;
    };
    entity Brand as projection on db.Brand;
}