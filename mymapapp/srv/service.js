const cds = require('@sap/cds');
const axios = require('axios');
async function fetchLocation(query){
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
    return response.data[0];
}
module.exports = cds.service.impl(function () {
    this.on('getLocationbycity', async (req) => {
        try {
            const city = req.data.city;
            const data = await fetchLocation(city);
            console.log(data);
            return {
                name: data.display_name,
                latitude: data.lat,
                longitude: data.lon
           };
        } catch (error) {
            console.error(error.message); 
            return { error: error.message };
        }
    });
    
    this.on('getLocationbypincode', async (req) => {
        try{
           const pincode = req.data.pincode;
          const data = await fetchLocation(pincode);
            console.log(data);
            return {
    pincode: data.name,
    line1: data.display_name.split(',').map(item => item.trim()),
    latitude:data.lat,
    longitude:data.lon,
               };
        } catch (error) {
            console.error(error.message);
            return { error: error.message };
        }
    });
    this.on('getDistrictList', async (req) => {
        try{
const  state= req.data.state;
            const query = `
            [out:json];
area["name"="${state}"]["boundary"="administrative"]->.searchArea;
node["place"~"city|town"](area.searchArea);
out;
            `;
            const response = await axios.get('https://overpass-api.de/api/interpreter',
                {
                  params:{data: query},                                  
                  headers:{'Content-Type': 'text/plain'}  
                });
         const elements = response.data.elements;
                      const result = elements.map(el=>({
                cityname: el.tags?.name||"unknown",
                latitude:el.lat,
                longitude:el.lon}));
            console.log(result);
            return result;
            } catch (error) {
            console.error(error.message);
            return { error: error.message };
        }
    });
        this.on('getCitiesList', async (req) => {
        try{
           const  district= req.data.district;
            const query = `
            [out:json];
area["name"="${district}"]["boundary"="administrative"]->.searchArea;
node["place"~"city|town"](area.searchArea);
out;
            `;
            const response = await axios.get('https://overpass-api.de/api/interpreter',
                {
                  params:{data: query},                                  
                  headers:{'Content-Type': 'text/plain'}  
                });
         const elements = response.data.elements;
                      const result = elements.map(el=>({
                cityname: el.tags?.name||"unknown",
                latitude:el.lat,
                longitude:el.lon}));
            console.log(result);
            return result;
            } catch (error) {
            console.error(error.message);
            return { error: error.message };
        }
    });
});