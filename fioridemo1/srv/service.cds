using { df as db } from '../db/schema';

service CatalogService {

    @odata.draft.enabled
    entity Products as projection on db.Products{
        *,
        null as statusCriticality : Integer
     }actions {
            action markAsOutOfStock();
        }

    entity Categories as projection on db.Categories;

    entity Suppliers as projection on db.Suppliers;

}

annotate CatalogService.Products with actions {
     markAsOutOfStock @Common.SideEffects: {
          TargetProperties: ['status','statusCriticality'],
            };
};