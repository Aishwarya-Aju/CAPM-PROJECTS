using {ems as db} from '../db/schema';
service RegistrationService {
     @restrict: [
        {
            grant: [
                'READ',
                'UPDATE'
            ],
            to   : 'Employee'
        },
        {
            grant: ['*'],
            to   : 'Organizer'
        }
    ]
    entity Events as projection on db.Events{
        *,
         sessions : redirected to Sessions,
    registrations : redirected to Registrations,
   null as availableSlots : Integer,
null as capacityStatus : String,
null as statusCriticality : Integer
    };
    entity Employees as projection on db.Employees;
    entity Sessions as projection on db.Sessions actions {
         action register(employeeId:String);
    }
    entity Venues as projection on db.Venues;
    entity SessionPreferences as projection on db.SessionPreferences;
    entity Registrations as projection on db.Registrations {
    *,
    sessionPreferences : redirected to SessionPreferences,
    feedback : redirected to EventFeedback
} actions {
        action cancelRegistration(registrationCode: String) returns Registrations;
        action SubmitFeedback(overallRating: Integer,contentRating: Integer,speakerRating: Integer,comments:String(250)) returns EventFeedback;
    }
    @odata.draft.enabled
    entity EventFeedback as projection on db.EventFeedback;
    //action promoteFromWaitlist(eventId: UUID, employeeId: UUID) returns String;
    function getCapacityStatus(eventID: UUID) returns String;
}