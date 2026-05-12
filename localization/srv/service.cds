using { loc.db as db} from '../db/schema';
service mylocalisation{
    entity BookShop as projection on db.BookShop;
    entity BookShoptext as projection on db.BookShop.texts;
}