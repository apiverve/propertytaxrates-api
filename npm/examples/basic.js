/**
 * Basic Example - Property Tax Rates API
 *
 * This example demonstrates how to use the Property Tax Rates API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const propertytaxratesAPI = require('../index.js');

// Initialize the API client
const api = new propertytaxratesAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  county: "Cook",
  state: "IL",
  fips: "17031",
  zip: "60601"
};

// Make the API request using callback
console.log('Making request to Property Tax Rates API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
