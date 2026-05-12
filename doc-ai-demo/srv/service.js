const cds = require('@sap/cds');
const axios = require('axios');
const FormData = require('form-data');
const multer = require('multer');
const qs = require('qs');

console.log("SERVICE FILE LOADED ✅");

const upload = multer();

// 🔥 Register Express route
cds.on('bootstrap', (app) => {

  console.log("BOOTSTRAP RUNNING ✅");

  app.post('/process', upload.single('file'), async (req, res) => {

    console.log("API HIT ✅");

    try {
      const file = req.file;

      if (!file) {
        return res.status(400).json({ error: "No file uploaded" });
      }

      console.log("File received:", file.originalname);

      // 🔹 Step 1: Get OAuth Token
      const tokenResponse = await axios.post(
        process.env.DOC_AI_TOKEN_URL,
        qs.stringify({
          grant_type: "client_credentials"
        }),
        {
          auth: {
            username: process.env.DOC_AI_CLIENT_ID,
            password: process.env.DOC_AI_CLIENT_SECRET
          },
          headers: {
            "Content-Type": "application/x-www-form-urlencoded"
          }
        }
      );

      const accessToken = tokenResponse.data.access_token;

      console.log("TOKEN RECEIVED ✅");

      // 🔹 Step 2: Prepare file for Document AI
      const formData = new FormData();
      formData.append('file', file.buffer, file.originalname);

      // 🔹 Step 3: Call Document AI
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

      console.log("DOCUMENT AI RESPONSE ✅");

      // 🔹 Send response to frontend
      res.json(response.data);

    } catch (error) {
      console.error("ERROR ❌", error.response?.data || error.message);

      res.status(500).json({
        error: "Document AI failed",
        details: error.response?.data || error.message
      });
    }

  });

});

// Dummy CAP handler (optional but safe)
module.exports = cds.service.impl(() => {});