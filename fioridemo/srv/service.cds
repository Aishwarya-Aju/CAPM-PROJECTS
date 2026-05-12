using { ff as db} from '../db/schema';
service flowerApi{
    entity flowers as projection on db.flowers;
}