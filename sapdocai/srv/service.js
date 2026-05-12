const cds = require('@sap/cds');
const axios = require('axios');
const FormData = require('form-data');
const fs = require('fs');
require('dotenv').config();
module.exports = cds.service.impl(function () {
this.on('processDocument', async (req) => {
     const { fileName, mimeType } = req.data;
    try {
      //  Get OAuth Token
      const tokenResponse = await axios.post(
        process.env.DOC_AI_TOKEN_URL,
        'grant_type=client_credentials',
        {
          headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
          auth: {
            username: process.env.DOC_AI_CLIENT_ID,
            password: process.env.DOC_AI_CLIENT_SECRET
          }
        }
      );
       const accessToken = tokenResponse.data.access_token;
 
      // Read file
      const filePath = `./uploads/${fileName}`;
      const formData = new FormData();
 
formData.append('file', fs.createReadStream(filePath), {
  filename: fileName,
  contentType: mimeType
});
 
formData.append('options', JSON.stringify({
  clientId: "default",
  schemaName: "SAP_invoice_schema"
}));
 
      //  Call Document AI
      const response = await axios.post(
        `${process.env.DOC_AI_API_URL}/document-information-extraction/v1/document/jobs`,
        formData,
        {
          headers: {
            ...formData.getHeaders(),
            Authorization: `Bearer ${accessToken}`
          }
        }
      );
 
      const jobId = response.data.id;
      console.log("Job ID:", jobId);
      let result;
let status = "PENDING";
for (let i = 0; i < 10; i++) {
  await new Promise(r => setTimeout(r, 3000));
  const res = await axios.get(
    `${process.env.DOC_AI_API_URL}/document-information-extraction/v1/document/jobs/${jobId}`,
    {
      headers: {
        Authorization: `Bearer ${accessToken}`
      }
    }
  );
  status = res.data.status;
  console.log("Polling Status:", status);
  if (status === "DONE") {
    result = res.data;
    break;
  }
}

// 4. Handle not finished
if (status !== "DONE") {
  return "⏳ Processing not finished yet. Try again.";
}
 
  const extraction = result.extraction;
  console.log(extraction);
  const rawItems = extraction.lineItems || [];

const items = rawItems.map(row => {

  const getField = (name) =>
    row.find(f => f.name === name)?.value || null;

  return {
    item: getField("description"),
    quantity: getField("quantity"),
    price: getField("unitPrice"),
    total: getField("netAmount")
  };
});
console.log("Line Items:");
items.forEach(i => {
  console.log(`Item: ${i.item}, Qty: ${i.quantity}, Price: ${i.price}, Total: ${i.total}`);
});
      return " Processed Successfully";
 
    } catch (err) {
      console.error(err.response?.data || err.message);
      req.error(500, 'Document AI failed');
    }
  });
});