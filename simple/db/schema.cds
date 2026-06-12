namespace cem;

using { cuid, managed } from '@sap/cds/common';

type EventType : String enum {
    Conference;
    Training;
    Workshop;
    Webinar;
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

entity Employees : cuid, managed {
    employeeCode   : String(20);
    fullName       : String(100);
    email          : String(100);
    department     : String(100);
}

entity Venues : cuid, managed {
    venueCode      : String(20);
    name           : String(100);
    location       : String(200);
    capacity       : Integer;
    facilities     : LargeString;
}

entity Events : cuid, managed {
    eventCode              : String(20);
    title                  : String(200);
    description            : LargeString;
    eventType              : EventType;
    startDateTime          : Timestamp;
    endDateTime            : Timestamp;
    venue                  : Association to Venues;
    maxCapacity            : Integer;
    currentRegistrations   : Integer @Core.Computed;
    status                 : EventStatus default 'Draft';
    organizer              : Association to Employees;
    sessions               : Composition of many Sessions
                                on sessions.event = $self;
}

entity Sessions : cuid, managed {
    event          : Association to Events;
    title          : String(200);
    speaker        : String(100);
    startTime      : Timestamp;
    endTime        : Timestamp;
    roomNo         : String(20);
    maxAttendees   : Integer;
}

entity Registrations : cuid, managed {
    event               : Association to Events;
    employee            : Association to Employees;
    registrationDate    : Timestamp;
    status              : RegistrationStatus;
    sessionPreferences  : Composition of many SessionPreferences
                             on sessionPreferences.registration = $self;
    feedback            : Association to EventFeedback;
}

entity SessionPreferences : cuid {
    registration    : Association to Registrations;
    session         : Association to Sessions;
    preferenceRank  : Integer;
}

entity EventFeedback : cuid {
    registration    : Association to Registrations @assert.unique;
    overallRating   : Integer;
    contentRating   : Integer;
    speakerRating   : Integer;
    comments        : LargeString;
    submittedAt     : Timestamp;
}