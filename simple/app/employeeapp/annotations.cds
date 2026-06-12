using RegistrationService as service from '../../srv/registration-service';
annotate service.Registrations with @(
   UI.Identification: [
    {
        $Type: 'UI.DataFieldForAction',
        Action: 'RegistrationService.register',
        Label: 'Register'
    },
    {
        $Type: 'UI.DataFieldForAction',
        Action: 'RegistrationService.cancelRegistration',
        Label: 'Cancel Registration'
    },
    {
        $Type: 'UI.DataFieldForAction',
        Action: 'RegistrationService.promoteFromWaitlist',
        Label: 'Promote Waitlist'
    }
],
    UI.HeaderInfo: {
        TypeName: 'Registration',
        TypeNamePlural: 'Registrations',
        Title: {
            Value: employee_ID
        },
        Description: {
            Value: status
        }
    },
    UI.SelectionFields:{
        event_ID,
        employee_ID,
        registrationDate,
        status
    },   
  
    UI.Facets : [
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Registration Details',
            Target: '@UI.FieldGroup#Registration'
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Feedback',
            Target: 'feedback/@UI.FieldGroup#Feedback'
        }
    ],
     UI.FieldGroup#Registration: {
        Data: [
            { Value: event_ID },
            { Value: employee_ID },
            { Value: registrationDate },
            { Value: status }
        ]
    },
      UI.FieldGroup#Feedback: {
        Data: [
            { Value: overallRating },
            { Value: contentRating },
            { Value: speakerRating },
            { Value: comments },
            { Value: submittedAt }
        ]
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'event_ID',
            Value : event_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'employee_ID',
            Value : employee_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'registrationDate',
            Value : registrationDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'status',
            Value : status,
        },
    ],
);

annotate service.Registrations with {
    feedback @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'EventFeedback',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : feedback_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'overallRating',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'contentRating',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'speakerRating',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'comments',
            },
        ],
    }
};

