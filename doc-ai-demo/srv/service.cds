service DocumentService {
    action processDocument(file: LargeBinary) returns String;
}