
service DocAIService {
    action processDocument(fileName: String, mimeType: String) returns String;
}