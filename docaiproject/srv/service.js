const cds = require('@sap/cds');
const fs = require('fs');
const FormData = require('form-data');
 
module.exports = cds.service.impl(async function () {
 
  const { Documents } = this.entities;
 
  const docAI = await cds.connect.to('DocumentAI');
 
  this.on('process', async (req) => {
 
    const { fileName, mimeType } = req.data;
 
    const filePath = `./uploads/${fileName}`;
    const fileStream = fs.createReadStream(filePath);
 
    const formData = new FormData();
    formData.append('file', fileStream);
 
    try {
 
      // 🚀 CAP handles destination + token automatically
      const response = await docAI.send({
        method: 'POST',
        path: '/document-information-extraction/v1/document/jobs',
        headers: formData.getHeaders(),
        data: formData
      });
 
      const extracted = JSON.stringify(response);
 
      // 💾 Store in DB
      await INSERT.into(Documents).entries({
        fileName,
        mimeType,
        extractedData: extracted,
        createdAt: new Date()
      });
 
      return "Processed Successfully";
 
    } catch (err) {
      console.error(err);
      req.error(500, 'Document AI processing failed');
    }
  });
 
});