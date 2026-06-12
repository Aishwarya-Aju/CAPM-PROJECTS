using { cem as db } from '../db/schema';

service RegistrationService {

    @odata.draft.enabled
    entity Registrations as projection on db.Registrations;

    entity EventFeedback as projection on db.EventFeedback;

    action register(eventID : UUID, employeeID : UUID) returns String;
    action cancelRegistration(regID : UUID) returns String;
    action promoteFromWaitlist(eventID : UUID) returns String;
}