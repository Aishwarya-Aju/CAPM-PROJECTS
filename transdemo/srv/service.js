const cds = require('@sap/cds');
module.exports = cds.service.impl(async function(){
    const trr = await cds.connect.to("tr");
    this.on('translate',async(req)=>{
      
        const { text,from,to}  =req.data;
        try{
        const result = await trr.send({
            method:'POST',
            path:`/api/v1/translation/?sourceLanguage=${from}&targetLanguage=${to}`,
            headers:{'content-Type':"text/plain"},
            data:text
        });
        const decoded = Buffer.from(result.data,'base64').toString('utf-8');
        return decoded;
    }
    catch(e){
        return e.message;
    }
    });
});