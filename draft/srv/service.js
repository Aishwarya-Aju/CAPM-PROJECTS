const cds = require('@sap/cds');
const { message } = require('@sap/cds/lib/log/cds-error');
const { UPDATE } = require('@sap/cds/lib/ql/cds-ql');
module.exports = cds.service.impl( function () {
const { Chocolates, Brand} = this.entities;


this.on('addStock',async (req) =>{
 const stock = req.data.stock;
 const Id = req.params[0].Id;
 const res = await SELECT.one.from(Chocolates).where({Id:Id});
 const newstock = res.stock+stock;
 await UPDATE(Chocolates).set({stock : newstock}).where({Id: Id});
 console.log(stock);
 req.info({message:'stock updated'});
})


})