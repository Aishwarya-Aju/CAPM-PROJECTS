using { docai as my } from '../db/schema';
 
service DocAIService {
    entity Documents as projection on my.Documents;
 
    action process(fileName: String, mimeType: String) returns String;
}