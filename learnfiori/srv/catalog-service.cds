using {my.company as db} from '../db/schema';

service CatalogService {
  
@Capabilities.TopSupported: true
@Capabilities.SkipSupported: true
    entity Products as projection on db.Products {
        *,
        null as statusCriticality : Integer
    };
    entity Suppliers as projection on db.Suppliers;
}