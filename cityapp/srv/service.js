const cds = require('@sap/cds');
const { getCountries, getStatesOfCountry, getCitiesOfState } = require('@countrystatecity/countries');
module.exports = cds.service.impl(async function() {
// Get all countries (lightweight - ~5KB)
this.on('display',async (req)=>{
//const countries = await getCountries();
//console.log(countries);
// { id: 1, name: "United States", iso2: "US", emoji: "🇺🇸", ... }

// Get all states in a country (~10-100KB depending on country)
//const states = await getStatesOfCountry('IN');
//console.log(states);
// { id: 1, name: "California", iso2: "CA", ... }

// Get all cities in a state (~5-200KB depending on state)
const cities = await getCitiesOfState('IN', 'KL');
console.log(cities);
// { id: 1, name: "Los Angeles", latitude: "34.05", ... }
});
});