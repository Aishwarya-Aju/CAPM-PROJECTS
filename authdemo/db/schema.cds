namespace demo.db;
using { managed } from '@sap/cds/common';
entity Orders:managed{
    key ID : UUID;
    orderNumber : String(10);
    customerName: String(100);
    Status :String(20);
}