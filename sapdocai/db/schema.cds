namespace docai;
 
entity Documents {
    key ID        : UUID;
    fileName      : String;
    mimeType      : String;
    extractedData : LargeString;
    createdAt     : Timestamp;
}