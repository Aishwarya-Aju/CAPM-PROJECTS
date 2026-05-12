const cds =require('@sap/cds');
const axios = require('axios');

module.exports = cds.service.impl(async function() {
const { Vehicles ,Orders,Dealers,Customer,StockDetails,Warranty,StateListView,VehicleDealers} = this.entities;
const de = await cds.connect.to("mynewdest");
// const stateData = new Map([["TamilNadu",{code:'TN',tax:0.15}],
//     ["Kerala",{code:'KL',tax:0.18}],
//     ["Karnataka",{code:'KA',tax:0.19}],
//     ["MadhyaPradesh",{code:'MP',tax:0.20}]
// ]);
// this.before('*','*',async(req)=>{
//    const hit = req.target.name;
//    const event = req.event;
//     console.log(`the entity accessed is ${hit} and the action performed is ${event}`);
// });
// this.after('*','*', async(data,req)=>{
//     const event = req.event;
//     console.log(`The operation ${req.event} is successfully performed on ${req.target}`);
// });

this.on('READ', 'Dealers', async (req, next) => {
    console.log("api fetching started");
    const dealers = await SELECT.from(Dealers);
    console.log(dealers);
    for (let dealer of dealers) {
        try {
            const loc = dealer.location;
            console.log("calling location"+loc);

console.log(de);
const res = await de.send({
    method:'GET',
    path:`/odata/v4/map/getLocationbycity(city='${loc}')`
});
console.log(res);
          dealer.latitude = res.latitude;
            dealer.longitude = res.longitude;
        }
            catch (e) {
           // console.log(e);
            dealer.latitude = null;
            dealer.longitude = null;
        }
    }
      return dealers;
});

});








// this.before('CREATE',Vehicles,async(req)=>{
// console.log("before function is called");
// const {state,vehicleID} = req.data;   
// const reqfield = ['vehicleID','modelName','currentPrice','state'];
// for(let field of reqfield)
//  {
//   if(!req.data[field])
// {
//      req.reject(400,`${field} Field is missing`);
//  }
// }
// });
// this.on('UPDATE','Vehicles',async(req)=>{
//     const { currentPrice,vehicleID} = req.data;
//     const c = await SELECT.one.from(Vehicles).where({vehicleID:vehicleID});
//     console.log(c);
//     if(!c)
//     {
//         req.reject(400,"Vehicle does not exist");
//     }
//     console.log("before update:",c.previousPrice);
//     req.data.previousPrice = c.currentPrice;
//     console.log("after update",req.data.previousPrice);
// });
// this.on('READ','StateListView',async(req)=>{
//     const data = await SELECT.distinct.from(StateListView);
//     return data;
// });
// this.before('CREATE',Orders,async(req)=>{
// const {orderID,quantity,vehicle_vehicleID,customer_customerID} = req.data;
// const stock = await SELECT.one.from(StockDetails).where({vehicles_vehicleID:vehicle_vehicleID});
// console.log("Stock available",stock.inStock);
//     if(stock.inStock <= req.data.quantity){
//      req.reject(400,'vehicle ${vehicle_vehicleID} is out of stock');
//             }
// });
// this.on('CREATE',Vehicles,async(req)=>{
// const code = req.data.vehicleID
// const prefix = stateData.get(req.data.state).code;
// req.data.vehicleID =prefix+code;
// req.data.createdBy = req.user.id;
// console.log(req.data);
// await INSERT.into(Vehicles).entries(req.data);
// });
// this.before('CREATE','Warranty',async(req)=>{
//     const { vehicle_vehicleID} = req.data;
//     req.data.warrantyId = 'W'+ vehicle_vehicleID.trim(2);
//     console.log(req.data.warrantyId);
// });
// this.on('CREATE',Orders, async(req)=>{
// const {orderID,quantity,vehicle_vehicleID} = req.data;
// const v = await SELECT.one.from(StockDetails).where({vehicles_vehicleID:vehicle_vehicleID});
// console.log(v);
// const newstock = (v.inStock)-(quantity);
//  console.log(typeof(v.inStock),v.inStock);
//  console.log(typeof(quantity),quantity);
//  console.log(typeof(newstock),newstock);
//  await INSERT.into(Orders).entries(req.data);
//  await  UPDATE(StockDetails).set({ inStock: newstock}).where({vehicles_vehicleID:vehicle_vehicleID});
//  return `Order placed sucessfully and stockDetails updated`;
// });

// this.before('CREATE',Dealers,async(req)=>{
//      console.log("before Dealer");
//  const {dealerID,dealerName,location,state} = req.data;
//  const reqfield = [dealerID,dealerName,location,state];
//  for ( let field of reqfield)
//  {
//          if(!req.data[field])
//          req.reject(400,'${field} is missing in the entry');
//  }
// console.log("all good in entry Dealer-- proceed");
// });
// this.before('CREATE','Warranty',async(req)=>{
//     //warrantyId,vehicle_vehicleID,freewarrantyperiod
//     const {warrantyId,vehicle_vehicleID,freewarrantyperiod} = req.data;
//     const reqfield = ['warrantyId','vehicle_vehicleID','freewarrantyperiod'];
//     for (let field of reqfield )
//     {
//         if(!req.data[field])
//             req.reject(400,`Field ${field} is missing`);

//     }
//     const v = await SELECT.one.from('Vehicles').where({vehicleID:vehicle_vehicleID});
//     if(!v)
//     {
//         req.error(400,'Vehcile id is not found , check the id ');
//     }
// });
// this.before('CREATE','StockDetails',async(req)=>{
//     //stockID,vehicles_vehicleID,inStock,location
//     const {stockID,vehicles_vehicleID,inStock,location} = req.data;
//     const reqfield = ['stockID','vehicles_vehicleID','inStock','location'];
//     for (let field of reqfield )
//     {
//         if(!req.data[field])
//             req.reject(400,`Field ${field} is missing`);

//     }
//     const v = await SELECT.one.from('Vehicles').where({vehicleID:vehicles_vehicleID});
//     if(!v)
//     {
//         req.error(400,'Vechile id is not found to create stockdetails ');
//     }
// });
// this.before('CREATE',VehicleDealers,async(req)=>{
//     const {vehicle_vehicleID,dealer_dealerID} = req.data;
//     const reqfield = ['vehicle_vehicleID','dealer_dealerID'];
//     for (let field of reqfield )
//     {
//         if(!req.data[field])
//             req.reject(400,`Field ${field} is missing`);

//     }
//     const v = await SELECT.one.from('Vehicles').where({vehicleID:vehicle_vehicleID});
//     if(!v)
//     {
//         req.error(400,'Vechile id is not found to create stockdetails ');
//     }
//     const d = await SELECT.one.from('Dealers').where({dealerID:dealer_dealerID});
//     if(!d)
//     {
//         req.error(400,'the mentioned dealer is not available, kindly enter dealer details first');
//     }
// });



//  this.on('approveVehicle', async(req) =>{
//      const {vehicleID} = req.data;
//      const vehicle = await SELECT.one.from(Vehicles).where({vehicleID:vehicleID});
//     if(!vehicle){
//         return req.error(404, "Vehicle not found , check your vehicleID");
//    }

//    await UPDATE(Vehicles).set({Status:'Approved'}).where({vehicleID:vehicleID});

//  return `VehicleID ${vehicleID} is approved`;
// });


// this.on('getTotalOrderValue',async(req)=>{
//      const {vehicleID} = req.data;
//      const vehicle = await SELECT.one.from(Vehicles).where({vehicleID:vehicleID});
// if(!vehicle){
//      return req.error(404, "Vehicle not found , check your vehicleID");
//  }
//    const orders = await SELECT.from(Orders).where({vehicle_vehicleID:vehicleID}); 
// const tax = stateData.get(vehicle.state).tax;
// let total =0;
// let count =0;
// let qty =0;
// for(let order of orders){
//    total +=order.quantity*vehicle.currentPrice;  
//    count++;                                
//    qty +=order.quantity;                 
//   }
//  console.log("tax",tax);
//  let GST = total*tax;   
 
// let FinalAmount = total+GST;
// console.log("total order count",count);

// console.log("total qty",qty);
// console.log("currentprice",vehicle.currentPrice);
//  console.log("total amount",total);
//  console.log("total",total);
//   console.log("GST",GST);
//  console.log("Final cost ",FinalAmount);
//  return `Total Bill Value = ${total} GST Amount = ${GST}, TOTAL AMOUNT : ${FinalAmount} `;
// }); 
//});


// this.after('CREATE',Orders,async(req)=>{
//      console.log('ORDER Placed Successfully ');
//  });
// this.after('CREATE',Dealers,async(req)=>{
//     console.log('Dealers added Successfully');
//  });
// this.after('CREATE',Vehicles,async(req)=>{
//     console.log('Vehicle details added Successfully');
// });

// this.before('CREATE','*', async(req)=>{
//  const reqfield = Object.keys(req.target.elements);
// for(let field of reqfield)
// {
//   if(!req.data[field])
//  {
//      req.reject(400,`${field} Field is missing`);
//  }
// }
// });
