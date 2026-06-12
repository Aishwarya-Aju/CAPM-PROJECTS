using EventService as service from '../../srv/event-service';
annotate service.Events with @(
     UI.Identification: [
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'EventService.publishEvent',
            Label: 'Publish Event'
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'EventService.closeRegistration',
            Label: 'Close Registration'
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'EventService.cancelEvent',
            Label: 'Cancel Event'
        }
    ],
     UI.HeaderInfo: {
        TypeName: 'Event',
        TypeNamePlural: 'Events',
        Title: {
            Value: title
        },
        Description: {
            Value: eventCode
        }
    },
     UI.SelectionFields: [
        eventCode,
        title,
        eventType,
        status,
        startDateTime
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'eventCode',
                Value : eventCode,
            },
            {
                $Type : 'UI.DataField',
                Label : 'title',
                Value : title,
            },
            {
                $Type : 'UI.DataField',
                Label : 'description',
                Value : description,
            },
            {
                $Type : 'UI.DataField',
                Label : 'eventType',
                Value : eventType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'startDateTime',
                Value : startDateTime,
            },
            {
                $Type : 'UI.DataField',
                Label : 'endDateTime',
                Value : endDateTime,
            },
            {
                $Type : 'UI.DataField',
                Label : 'maxCapacity',
                Value : maxCapacity,
            },
            {
                $Type : 'UI.DataField',
                Label : 'currentRegistrations',
                Value : currentRegistrations,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status',
                Value : status,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'General',
            Label : 'General Information',
            Target : '@UI.FieldGroup#General',
        },
         {
            $Type: 'UI.ReferenceFacet',
            Label: 'Sessions',
            Target: 'sessions/@UI.LineItem'
        }
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'eventCode',
            Value : eventCode,
        },
        {
            $Type : 'UI.DataField',
            Label : 'title',
            Value : title,
        },
               {
            $Type : 'UI.DataField',
            Label : 'eventType',
            Value : eventType,
        },
        {
            $Type : 'UI.DataField',
            Label : 'startDateTime',
            Value : startDateTime,
        },
        {
            $Type : 'UI.DataField',
            Label : 'endDateTime',
            Value : endDateTime,
        },
      {
        $Type: 'UI.DataField',
        Label: 'maxCapacity',
        Value: maxCapacity
      },
      {        $Type: 'UI.DataField',
        Label: 'currentRegistrations',
        Value: currentRegistrations
      },
        {
            $Type : 'UI.DataField',
            Label : 'status',
            Value : status,
        },
    ],
);

annotate service.Events with {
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
                LocalDataProperty : organizer_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'employeeCode',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'fullName',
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
annotate EventService.Sessions with @(
    UI.LineItem: [
        { Value: title, Label: 'Session Title' },
        { Value: speaker, Label: 'Speaker' },
        { Value: startTime, Label: 'Start Time' },
        { Value: endTime, Label: 'End Time' },
        { Value: roomNo, Label: 'Room No' },
        { Value: maxAttendees, Label: 'Max Attendees' }
    ],

    UI.HeaderInfo: {
        TypeName: 'Session',
        TypeNamePlural: 'Sessions',
        Title: {
            Value: title
        },
        Description: {
            Value: speaker
        }
    }
);