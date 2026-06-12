namespace ems;
using { cuid, managed } from '@sap/cds/common';
type EventType : String enum {
    Conference;
    Training;
    Workshop;
    Seminar;
    };
type EventStatus : String enum {
    Draft;
    Published;
    RegistrationClosed;
    Cancelled;
    Completed;
};
type RegistrationStatus : String enum {
    Confirmed;
    Waitlisted;
    Cancelled;
};

entity Events: cuid, managed{
    @assert.unique: true
    eventCode: String(10);
    title: String(100);
    description: String(500);
    @assert.range
    eventType: EventType;
    startDatetime: Timestamp;
    endDatetime: Timestamp;
    venue: Association to Venues;
    maxCapacity: Integer;
    currentRegistration: Integer default 0;
    @assert.range
    status: EventStatus default 'Draft';
    cancelReason: String(255) default '';  //to store cancelled reason
    organizer: Association to Employees;
    sessions: Composition of many Sessions on sessions.event = $self;
    registrations: Composition of many Registrations on registrations.event = $self;
    feedbacks : Association to many EventFeedback on feedbacks.event = $self;
    notifications : Association to many Notifications on notifications.event = $self;
}
entity Venues: cuid{
    @assert.unique: true
    venueCode: String(10);
    name: String(100);
    location: String(255);
    capacity: Integer;
    facilities: String(255);
    imageUrl: String(500);
}

entity Sessions: cuid{
   event: Association to Events;
   @assert.unique: true
   sessionCode: String(10);
   title: String(100);
   speaker: String(100);
   startDatetime: Timestamp;
   endDatetime: Timestamp;
   roomNo: String(10);
   maxAttendees: Integer;
   currentAttendees: Integer default 0;
   }

entity Registrations: cuid, managed{
    @assert.unique: true
    registrationCode: String(10);
    event: Association to Events;
    employee:Association to Employees;
    registrationDate: Timestamp;
    status: RegistrationStatus default 'Confirmed';
    sessionPreferences:  Composition  of many SessionPreferences on sessionPreferences.registration = $self;
    feedback : Composition of one EventFeedback on feedback.registration = $self;
    }
entity SessionPreferences: cuid{
   key registration: Association to Registrations;
   key session: Association to Sessions;
   preferenceRank: Integer;
    status: RegistrationStatus default 'Confirmed';
    createdAt: Timestamp;
    
}
entity EventFeedback: cuid,managed{
     registration: Association to Registrations; 
      event : Association to Events;
         @assert.range:[1,5]
    overallRating: Integer;
    @assert.range:[1,5]
    contentRating: Integer;
    @assert.range:[1,5]
    speakerRating: Integer;
    comments: String(255);
    submittedDate: Timestamp;
}
entity Employees{
    @assert.unique: true
    key employeeId : String;
    role:String(20);
    name: String(50);
    email: String(100);
    department: String(50);
}
entity Notifications : cuid, managed {
    employee     : Association to Employees;
    event : Association to Events;
    registration : Association to Registrations;
    type         : String(50);
    message      : String(500);
    isRead       : Boolean default false;
}