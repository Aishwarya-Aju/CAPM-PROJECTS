using flowerApi as service from '../../srv/service';
annotate service.flowers with {
    imageUrl @(
        UI.IsImageURL : true,
        Common.Label  : 'Product Image'
    );
};
annotate service.flowers with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
            $Type: 'UI.DataField',
            Label: 'Image',
            Value: imageUrl
        },
            {
                $Type : 'UI.DataField',
                Label : 'flowerName',
                Value : flowerName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'quantity',
                Value : quantity,
            },
            {
                $Type : 'UI.DataField',
                Label : 'cost',
                Value : cost,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type: 'UI.DataField',
            Label: 'Image',
            Value: imageUrl
        },
                     {
            $Type : 'UI.DataField',
            Label : 'quantity',
            Value : quantity,
        },
        {
            $Type : 'UI.DataField',
            Label : 'flowerName',
            Value : flowerName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'quantity',
            Value : quantity,
        },
        {
            $Type : 'UI.DataField',
            Label : 'cost',
            Value : cost,
        },
    ],
);

