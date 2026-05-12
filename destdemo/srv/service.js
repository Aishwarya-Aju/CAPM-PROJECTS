const cds = require('@sap/cds');
module.exports = cds.service.impl(async function () {
const de = await cds.connect.to('mynewdest');
  this.on('getData', async (req) => {
    try {
      console.log("getdata called");
      const loc = req.data.city;
      const res = await de.send({
    method:'GET',
    path:`/odata/v4/map/getLocationbycity(city='${loc}')`
});
      return res;

    } catch (error) {
      return error.message;
    }
  });

});

