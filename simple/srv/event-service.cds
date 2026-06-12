using { cem as db } from '../db/schema';

service EventService {

    entity Events as projection on db.Events;
    entity Venues as projection on db.Venues;
    entity Sessions as projection on db.Sessions;
    entity Employees as projection on db.Employees;

    action publishEvent(eventID : UUID) returns String;
    action cancelEvent(eventID : UUID, reason : String) returns String;
    action closeRegistration(eventID : UUID) returns String;

    function getCapacityStatus(eventID : UUID) returns String;
}