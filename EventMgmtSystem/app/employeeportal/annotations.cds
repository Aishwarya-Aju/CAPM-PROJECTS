using RegistrationService as service from '../../srv/RegistrationService';
annotate service.Events with {
    statusCriticality @Core.Computed;
    status @Common.ValueListWithFixedValues;
  }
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
    }

);
annotate service.Events with @(
      UI.HeaderInfo:{
        TypeName:'Event CataLogue',
        TypeNamePlural:'Event Catalogues',
        Title:{Value:title},
        Description:{Value:description}
    },
    UI.SelectionFields: [status],
     UI.DataPoint #currentRegistration : {
        Value         : currentRegistration,
        TargetValue:maxCapacity,
        Visualization : #Progress,
        Criticality:statusCriticality
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'EventCode',
            Value : eventCode,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Title',
            Value : title,
        },
                {
            $Type : 'UI.DataField',
            Label : 'StartDatetime',
            Value : startDatetime,
        },
       {
    $Type: 'UI.DataFieldForAnnotation',
    Label: 'Current Registration',
    Target: '@UI.DataPoint#currentRegistration'
    
},
         {
            $Type: 'UI.DataField',
            Label: 'Available Slots',
            Value: availableSlots
        },
        {
            $Type: 'UI.DataField',
            Label: 'Capacity Status',
            Value: capacityStatus,
            Criticality: statusCriticality
        },
         {
    $Type: 'UI.DataField',
    Label: 'Max Capacity',
    Value: maxCapacity
}
          ],
    UI.Facets:[
         {
            $Type: 'UI.ReferenceFacet',
            Label: 'Sessions',
            Target: 'sessions/@UI.LineItem'
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'My Registration Details',
            Target: 'registrations/@UI.LineItem'
        },
    
        ]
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
    venue @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Venues',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : venue_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'venueCode',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'location',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'capacity',
            },
        ],
    }
};

annotate service.Events with {
    organizer @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Employees',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : organizer_employeeId,
                ValueListProperty : 'employeeId',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'role',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'email',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'department',
            },
        ],
    }
};


annotate service.Sessions with @(
    UI.LineItem: [
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'RegistrationService.register',
            Inline: true,
            Label: 'Register'
        },
        {
            $Type: 'UI.DataField',
            Label: 'Session Code',
            Value: sessionCode
        },
        {
            $Type: 'UI.DataField',
            Label: 'Session Title',
            Value: title
        },
        {
            $Type: 'UI.DataField',
            Label: 'Speaker',
            Value: speaker
        },
        {
            $Type: 'UI.DataField',
            Label: 'Start Time',
            Value: startDatetime
        },
        {
            $Type: 'UI.DataField',
            Label: 'End Time',
            Value: endDatetime
        },
        {
            $Type: 'UI.DataField',
            Label: 'Room',
            Value: roomNo
        },
        {
            $Type: 'UI.DataField',
            Label: 'Capacity',
            Value: maxAttendees
        },
        {
            $Type: 'UI.DataField',
            Label: 'Registered',
            Value: currentAttendees
        }
    ]
);

annotate service.Registrations with @(
    UI.HeaderInfo: {
        TypeName: 'Registration',
        TypeNamePlural: 'Registrations',
        Title: { Value: registrationCode },
        Description: { Value: status }
    },
     UI.Facets: [
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'My Registered Session',
            Target: 'sessionPreferences/@UI.LineItem'
        },
       {
        $Type:'UI.ReferenceFacet',
        Label:'My Feedback',
        Target:'feedback/@UI.FieldGroup#FeedbackDetails'
       }
               ],
    UI.LineItem: [
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'RegistrationService.SubmitFeedback',
            Label : 'Submit Feedback'
        },
        {
            $Type:'UI.DataFieldForAction',
            Action:'RegistrationService.cancelRegistration',
            Label:'Cancel Registration'
        },
        {
            $Type: 'UI.DataField',
            Label: 'Registration Code',
            Value: registrationCode
        },
        {
            $Type: 'UI.DataField',
            Label: 'Event',
            Value: event.title
        },
        {
            $Type: 'UI.DataField',
            Label: 'Employee',
            Value: employee.name
        },
        {
            $Type: 'UI.DataField',
            Label: 'Registered On',
            Value: registrationDate
        },
        {
            $Type: 'UI.DataField',
            Label: 'Status',
            Value: status,
             ![@UI.Importance]: #High
        }
    ],

   );

annotate service.SessionPreferences with @(
          UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Label: 'Session Code',
            Value: session.sessionCode
        },
        {
            $Type: 'UI.DataField',
            Label: 'Session Title',
            Value: session.title
        },
        {
            $Type: 'UI.DataField',
            Label: 'Speaker',
            Value: session.speaker
        },
        {
            $Type: 'UI.DataField',
            Label: 'Start Time',
            Value: session.startDatetime
        },
        {
            $Type: 'UI.DataField',
            Label: 'End Time',
            Value: session.endDatetime
        },
        {
            $Type: 'UI.DataField',
            Label: 'Room',
            Value: session.roomNo
        },
        {
            $Type: 'UI.DataField',
            Label: 'Session Status',
            Value: status,
             ![@UI.Importance]: #High
        }
    ]
);

annotate service.EventFeedback with @(
    UI.FieldGroup #FeedbackDetails: {
        Data: [
            {
             $Type:'UI.DataField',
             Label:'Registration ID',
             Value: registration_ID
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
            }
        ]
    }
);
annotate service.Sessions actions {
     register      @Common.SideEffects: {TargetProperties: [
        'Registered'
           ], };
    
}
annotate service.Registrations actions{
  SubmitFeedback @Common.SideEffects: {
        TargetEntities : ['EventFeedback']
    };
 cancelRegistration @Common.SideEffects:{
    TargetEntities: ['Registrations']
 }
}