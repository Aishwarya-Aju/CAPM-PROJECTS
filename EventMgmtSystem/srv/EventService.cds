using {ems as db} from '../db/schema';

service EventService {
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

    entity Events as
        projection on db.Events {
            *,
            null as statusCriticality : Integer,
        }
        actions {
            action   createEvent(in: many $self,
                                 title: String(100),
                                 description: String(500),
                                 eventType: String,
                                 startDatetime: Timestamp,
                                 endDatetime: Timestamp,
                                 venue_ID: UUID,
                                 maxCapacity: Integer,
                                 organizer_ID: String

            )                                               returns Events;

            action   publishEvent();
            action  markAsCompleted();
            action   cancelEvent(cancelReason: String(255)) returns Events;
            action   closeRegistration()                    returns Events;
            function getCapacityStatus() returns {
                registeredCount : Integer;
                waitlistedCount : Integer;
                availableSlots  : Integer;
            };
              // function getCapacityChart() returns array of CapacityChart;

        }
    entity Venues             as projection on db.Venues;
    entity Notifications      as projection on db.Notifications;
    entity SessionPreferences as projection on db.SessionPreferences;

    entity Sessions           as projection on db.Sessions
        actions {
            action createSession(in: many $self,
                                 //sessionCode: String,
                                 title: String(100),
                                 speaker: String(100),
                                startDatetime: Time,
                                endDatetime: Time,
                                 roomNo: String(10),
                                 maxAttendees: Integer, ) returns Sessions;
        }

}
