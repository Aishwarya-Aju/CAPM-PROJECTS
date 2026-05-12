using {demo.db as db} from '../db/schema';
service data{
    entity order @(restrict :[
        {
            grant:['READ'],
            to:['Riskviewer']
        },
        {
            grant:['*'],
            to:['RiskManager']
        }
    ]) as projection on db.Orders;
}