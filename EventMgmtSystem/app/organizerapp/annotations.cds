using {EventService as service} from '../../srv/EventService';
annotate service.Events with {
    statusCriticality @Core.Computed;
     status @Common.ValueListWithFixedValues;
      status @Common.Label : 'Search by Event Status';
      eventType @common.Label : 'Search by Event Type';
      eventType @Common.ValueListWithFixedValues;
}

annotate service.Venues with {
imageUrl @(
        UI.IsImageURL: true,
        Common.Label : 'HALL',
        Common.QuickInfo: 'HALL IMAGE'
    );
    }

annotate service.Events with @(
    UI.HeaderInfo:{
    TypeName: 'EVENT MANAGEMENT SYSTEM',
    TypeNamePlural:'EVENT MANAGEMENT SYSTEMS',
    Title:{
        Value: title
    },
    Description:{
        Value : description
    }
    },
    UI.SelectionFields : [status,eventType],
   
    UI.Identification: [
               {
            $Type : 'UI.DataFieldForAction',
            Action : 'EventService.getCapacityStatus',
            Label  : 'Capacity Status'
        }
          ],
    

    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'EVENT CODE',
                Value: eventCode,
            },
            {
                $Type: 'UI.DataField',
                Label: 'EVENT',
                Value: title,
            },
            {
                $Type: 'UI.DataField',
                Label: 'DESCRIPTION',
                Value: description,
            },
            {
                $Type: 'UI.DataField',
                Label: 'EVENT TYPE',
                Value: eventType,
            },
            {
                $Type: 'UI.DataField',
                Label: 'START DATE',
                Value: startDatetime,
            },
            {
                $Type: 'UI.DataField',
                Label: 'END DATE ',
                Value: endDatetime,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Total Participants',
                Value: maxCapacity,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Seat Filled',
                Value: currentRegistration,
            },
            {
                $Type: 'UI.DataField',
                Label: 'STATUS',
                Value: status,
            },
            {
                $Type: 'UI.DataField',
                Label: 'CANCEL REASON',
                Value: cancelReason,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'GeneratedFacet1',
            Label : 'General Information',
            Target: '@UI.FieldGroup#GeneratedGroup',
        },
        {
    $Type : 'UI.ReferenceFacet',
    Label : 'Venue Details',
    Target: 'venue/@UI.FieldGroup#VenueDetails',
},
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Session Details',
            Target: 'sessions/@UI.LineItem'
        },
        {
    $Type : 'UI.ReferenceFacet',
    Label : 'Feedback Entries',
    Target: 'feedbacks/@UI.LineItem'
},
{
    $Type : 'UI.ReferenceFacet',
    Label : 'Notification Entries',
    Target: 'notifications/@UI.LineItem'
},
   {
    $Type: 'UI.ReferenceFacet',
    Label: 'Registered List',
    Target: 'registrations/@UI.LineItem'
   }
    ],
    UI.LineItem                  : [        
        {
            $Type:'UI.DataFieldForAction',
            Action: 'EventService.createEvent',
            Label:'Create Event'
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'EventService.markAsCompleted',
            Label : 'Mark Completed'
        },
        
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'EventService.cancelEvent',
            Label : 'Cancel Event',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'EventService.closeRegistration',
            Label : 'closeRegistration',
        },
        {
            $Type:'UI.DataFieldForAction',
            Action: 'EventService.publishEvent',
            Label:'Publish',
            Inline:true
        },
        {
            $Type: 'UI.DataField',
            Label: 'EVENT CODE',
            Value: eventCode,
        },
        {
            $Type: 'UI.DataField',
            Label: 'EVENT',
            Value: title,
        },
        {
            $Type: 'UI.DataField',
            Label: 'EVENT TYPE',
            Value: eventType,
        },
               {
            $Type: 'UI.DataField',
            Label: 'DATE',
            Value: startDatetime,
            ![@UI.Importance]: #High
        },
        {
            $Type      : 'UI.DataField',
            Label      : 'STATUS',
            Value      : status,
            Criticality: statusCriticality,
             ![@UI.Importance]: #High
        },
        {
            $Type: 'UI.DataField',
            Label: 'COMMENT',
            Value: cancelReason
        },
    ],

);

annotate service.Events with {
        status @(
        Common.ValueList: {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Events',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status,
                    ValueListProperty : 'status'
                }
            ]
        }
    );
    eventType @(
        Common.ValueList: {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Events',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : eventType,
                    ValueListProperty : 'eventType'
                }
            ]
        }
    );
        venue @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Venues',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: venue_ID,
                ValueListProperty: 'ID',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'venueCode',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'location',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'capacity',
            },
        ],
    }
};

annotate service.Events actions {
    publishEvent      @Common.SideEffects: {TargetProperties: [
        'status',
        'statusCriticality'
    ], };

    cancelEvent       @Common.SideEffects: {TargetProperties: [
        'status',
        'statusCriticality',
        'cancelReason'
    ]};
    closeRegistration @Common.SideEffects: {TargetProperties: [
        'status',
        'statusCriticality'
    ]};
    markAsCompleted @Common.SideEffects: {TargetProperties: [
        'status',
        'statusCriticality'
    ]};
    
   createEvent (
   eventType @Common.ValueList: {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Events',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : eventType,
                    ValueListProperty : 'eventType'
                }
            ]
        },
     venue_ID @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Venues',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: venue_ID,
                ValueListProperty: 'ID',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'venueCode',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'location',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'capacity',
            },
        ],
    }
   );
}
annotate service.Venues with @(
    UI.FieldGroup #VenueDetails: {
        $Type: 'UI.FieldGroupType',
        Data: [
            {
                $Type: 'UI.DataField',
                Label: 'Hall Image',
                Value: imageUrl
            },
            {
                $Type: 'UI.DataField',
                Label: 'Venue Code',
                Value: venueCode
            },
            {
                $Type: 'UI.DataField',
                Label: 'Venue Name',
                Value: name
            },
            {
                $Type: 'UI.DataField',
                Label: 'Location',
                Value: location
            },
            {
                $Type: 'UI.DataField',
                Label: 'Capacity',
                Value: capacity
            },
            {
                $Type: 'UI.DataField',
                Label: 'Facilities',
                Value: facilities
            }
        ]
    }
);
annotate service.Sessions with @(
    UI.LineItem: [
        {
            $Type:'UI.DataFieldForAction',
            Action: 'EventService.createSession',
            Label:'Create Session'
        },
          {
                $Type: 'UI.DataField',
                Label:'Session Code',
                Value: sessionCode
            },
            {
                $Type: 'UI.DataField',
                Label: 'Title',
                Value: title,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Speaker',
                Value: speaker,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Room No',
                Value: roomNo,
                ![@UI.Importance]: #High
            },
            {
                $Type: 'UI.DataField',
                Label: 'Time',
                Value: startDatetime,
                ![@UI.Importance]: #High
            },
             {
                $Type: 'UI.DataField',
                Label: 'Participants',
                Value: maxAttendees,
                ![@UI.Importance]: #High
            }
        ]
);
annotate service.Notifications with @(
    UI.LineItem: [
        {
            $Type:'UI.DataField',
            Label:'Event Code',
            Value:event.eventCode
        },
        {
            $Type: 'UI.DataField',
            Label: 'Employee',
            Value: employee_employeeId
        },
        {
            $Type: 'UI.DataField',
            Label: 'Type',
            Value: type
        },
        {
            $Type: 'UI.DataField',
            Label: 'Message',
            Value: message
        },
        {
            $Type: 'UI.DataField',
            Label: 'Created By',
            Value: createdBy
        },
        {
            $Type: 'UI.DataField',
            Label: 'Created At',
            Value: createdAt
        }
    ]
);
annotate service.EventFeedback with @(

     UI.DataPoint #OverallRating : {
        Value         : overallRating,
        Visualization : #Rating
    },

    UI.DataPoint #ContentRating : {
        Value         : contentRating,
        Visualization : #Rating
    },

    UI.DataPoint #SpeakerRating : {
        Value         : speakerRating,
        Visualization : #Rating
    },
    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Label: 'Employee',
            Value: registration.employee_employeeId
        },
        {
                $Type : 'UI.DataFieldForAnnotation',
                Label : 'Overall Rating',
                Target: '@UI.DataPoint#OverallRating',
                 @HTML5.CssDefaults: {width: '180px'}
            },
            {
                $Type : 'UI.DataFieldForAnnotation',
                Label:'Content Rating',
                Target: '@UI.DataPoint#ContentRating',
                 @HTML5.CssDefaults: {width: '180px'}

            },
            {
                $Type : 'UI.DataFieldForAnnotation',
                Label:'Speaker Rating',
                Target: '@UI.DataPoint#SpeakerRating',
                 @HTML5.CssDefaults: {width: '180px'}
            },
        {
            $Type: 'UI.DataField',
            Label: 'Comments',
            Value: comments
        },
        {
            $Type: 'UI.DataField',
            Label: 'Submitted On',
            Value: submittedDate
        }
    ]
);
annotate service.Registrations with @(
    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Value: registrationCode,
            Label: 'Registration Code'
        },
      {
        $Type: 'UI.DataField',
        Value: sessionPreferences.session.sessionCode,
        Label:'Session Code'
      },
        {
            $Type: 'UI.DataField',
            Value: employee_employeeId,
            Label: 'Employee ID'
        },

        {
            $Type: 'UI.DataField',
            Value: status,
            Label: 'Status'
        },
        {
            $Type: 'UI.DataField',
            Value: sessionPreferences.createdAt,
            Label: 'Registered Date'
        }
    ]
);

