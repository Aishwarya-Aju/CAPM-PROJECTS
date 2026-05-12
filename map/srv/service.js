const cds = require('@sap/cds');
const axios = require('axios');
module.exports = cds.service.impl( function (){
  this.on('getLocation',async(req)=>{
    const query = req.data.query;
    const response = await axios.get('https://nominatim.openstreetmap.org/search',
                {
                    params: {
                        q: query,
                        format: 'json',
                        limit: 1
                    },
                    headers: { 'User-Agent': 'Aishu'   }
                });
                 if (!response.data || response.data.length === 0) {
        throw new Error("No data found");
    }
    console.log(response);
    const loc = response.data[0];
    return { 
        name:loc.display_name,
        longitude: loc.lon,
      latitude:loc.lat
    };
});
});