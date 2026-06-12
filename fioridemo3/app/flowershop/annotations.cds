using {CatalogService as CatalogService} from '../../srv/service';

annotate CatalogService.Flowers with {
    imageUrl @(
        UI.IsImageURL: true,
        Common.Label : 'Flower Image',
        Common.QuickInfo: 'Flower photo'
    );
    statusCriticality @Core.Computed;
    harvestDate @(
        UI.DataPoint: {
            Title: 'Harvest Date'
        }
    );
    expiryDate @(
        UI.DataPoint: {
            Title: 'Expiry Date'
        }
    );   
};

annotate CatalogService.Flowers with @(

     UI.DataPoint #Rating: {
        Title        : 'Flower Rating',
        Value        : rating,
        Visualization:#Rating,
        TargetValue:5
    },
UI.HeaderInfo:{
    TypeImageUrl : imageUrl,
    TypeName: 'FLOWER SHOP',
    TypeNamePlural:'FLOWER SHOPS',
    Title:{
        Value: flowerName
    },
    Description:{
        Value : scientificName
    }
    },
UI.SelectionFields:[status,category,color],
  UI.PresentationVariant:{
    Visualizations:['@UI.LineItem'],
    MaxItems:2
  },
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'flowerName',
                Value: flowerName,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Image',
                Value: imageUrl,
            },
            {
                $Type: 'UI.DataField',
                Label: 'scientificName',
                Value: scientificName,
            },
            {
                $Type: 'UI.DataField',
                Label: 'category',
                Value: category,
            },
            {
                $Type: 'UI.DataField',
                Label: 'color',
                Value: color,
            },
            {
                $Type: 'UI.DataField',
                Label: 'quantity',
                Value: quantity,
            },
            {
                $Type: 'UI.DataField',
                Label: 'cost',
                Value: cost,
            },
            {
                $Type: 'UI.DataField',
                Label: 'status',
                Value: status,
            },
            {
                $Type: 'UI.DataField',
                Label: 'rating',
                Value: rating,
            },
            {
                $Type: 'UI.DataField',
                Label: 'supplierType',
                Value: supplierType,
            },
            {
                $Type: 'UI.DataField',
                Label: 'imageUrl',
                Value: imageUrl,
            },
            {
                $Type: 'UI.DataField',
                Label: 'harvestDate',
                Value: harvestDate,
            },
            {
                $Type: 'UI.DataField',
                Label: 'expiryDate',
                Value: expiryDate,
            },
            {
                $Type: 'UI.DataField',
                Label: 'isSeasonal',
                Value: isSeasonal,
            },
            {
                $Type: 'UI.DataField',
                Label: 'discountPercent',
                Value: discountPercent,
            },
            {
                $Type: 'UI.DataField',
                Label: 'statusCriticality',
                Value: statusCriticality,
            },
        ],
    },
UI.FieldGroup #SeasonalInfo: {
        Data: [
            { Label : 'Seasonal', Value: isSeasonal },
            { Label : 'Discount',Value: discountPercent },
            { Label : 'Harvested',Value: harvestDate },
            { Label : 'Expiry',Value: expiryDate }
        ]
    },
UI.FieldGroup #shopdetails : {
    $Type : 'UI.FieldGroupType',
    Data: [
        {
            $Type : 'UI.DataField',
            Label :'Flower Name',
            Value : flowerName
        },
         {
            $Type : 'UI.DataField',
            Label :'Shop Name',
            Value : shop.shopname
        },
        {
            $Type : 'UI.DataField',
            Label :'Owner Name',
            Value : shop.ownerName
        },
        {
            $Type : 'UI.DataFieldWithUrl',
            Label :'Website',
            Value : shop.website
        },
    ]
},
            
    UI.Facets                    : [
    {
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup',
    },
     {
        $Type : 'UI.ReferenceFacet',
        Label : 'Shop Information',
        Target: '@UI.FieldGroup#shopdetails',
    },
     {
            $Type: 'UI.ReferenceFacet',
            Label : 'Seasonal Details',
            Target: '@UI.FieldGroup#SeasonalInfo'
        },
        {
    $Type: 'UI.ReferenceFacet',
    Label: 'Orders',
    Target: 'orders/@UI.LineItem'
}
    ],
    UI.LineItem                  : [
        {
    $Type             : 'UI.DataFieldForAnnotation',
    Label             : 'Rating',
    Target            : '@UI.DataPoint#Rating',
    @HTML5.CssDefaults: {width: '200px'}
},
        {
            $Type: 'UI.DataFieldForAction',
            Action : 'CatalogService.markAsOutOfStock',
            Label : 'Close Stock',
            Inline : true,
            Criticality : #Positive
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action : 'CatalogService.applyDiscount',
            Label : 'Apply Discount'
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action : 'CatalogService.restockFlower',
            Label : 'Add Stock',
            
        },
 {
                $Type: 'UI.DataField',
                Label : 'Image',
                Value : imageUrl,
            },
        {
            $Type : 'UI.DataField',
            Label : 'Flower Name',
            Value : flowerName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Scientific Name',
            Value : scientificName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : status,
            Criticality : statusCriticality,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Quantity',
            Value : quantity,
        },
    ],
);

annotate CatalogService.Flowers with {

    color @(
        Common.ValueList: {
            CollectionPath: 'Flowers',
            Parameters: [
                {
                    $Type: 'Common.ValueListParameterInOut',
                    LocalDataProperty: color,
                    ValueListProperty: 'color'
                }
            ]
        },
        Common.ValueListWithFixedValues: true
    );
category @(
        Common.Label: 'Category',
        Common.ValueList: {
            $Type: 'Common.ValueListType',
            CollectionPath: 'Flowers',
            
            Parameters: [
                {
                    $Type: 'Common.ValueListParameterInOut',
                    LocalDataProperty: category,
                    ValueListProperty: 'category'
                }
            ]
        },
        Common.ValueListWithFixedValues: true,
    );

    status @(
        Common.ValueList: {
            $Type: 'Common.ValueListType',
            CollectionPath: 'Flowers',
            Parameters: [
                {
                    $Type: 'Common.ValueListParameterInOut',
                    LocalDataProperty: status,
                    ValueListProperty: 'status'
                }
            ]
        },
        Common.ValueListWithFixedValues: true
    );
    



    shop @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Shops',
        Parameters: [
            {
                $Type: 'Common.ValueListParameterInOut',
                LocalDataProperty: shop_ID,
                ValueListProperty: 'ID'
            },
            {
                $Type: 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'shopname'
            },
            {
                $Type: 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'location'
            }
        ]
    }
    
};
annotate CatalogService.Flowers actions {
     markAsOutOfStock @Common.SideEffects: {
          TargetProperties: ['status','statusCriticality','quantity'],
            };
   
    applyDiscount @Common.SideEffects: {
        TargetProperties: [
            'discountPercent'
        ]
    };
    restockFlower @Common.SideEffects: {
        TargetProperties: [
            'quantity',
            'status',
            'statusCriticality'
        ]
    };

};
annotate CatalogService.Orders with @(

    UI.HeaderInfo: {
        TypeName: 'Order',
        TypeNamePlural: 'Orders',
        Title: { Value: customerName },
        Description: { Value: deliveryStatus }
    },

    UI.SelectionFields: [
        customerName,
        deliveryStatus,
        paymentStatus
    ],

    UI.LineItem: [
         {
                $Type: 'UI.DataField',
                Value: filename,
                Label: 'File Name'
            },
 
            {
                $Type: 'UI.DataField',
                Value: File,
                Label: 'Upload File'
            },
         {
            Value: customerName
        },
        {
            Value: orderDate
        },
        {
            Value: quantityOrdered
        },
        {
            Value: totalAmount
        },
        {
            Value: deliveryStatus,
            Criticality: deliveryCriticality
        },
        {
            Value: paymentStatus
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'CatalogService.markAsDelivered',
            Label: 'Deliver'
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'CatalogService.cancelOrder',
            Label: 'Cancel'
        },
       
    ]
);
annotate CatalogService.Orders actions {
     markAsDelivered @Common.SideEffects: {
          TargetProperties: ['deliveryStatus','deliveryCriticality'],
            };
   
    cancelOrder @Common.SideEffects: {
        TargetProperties: [
            'deliveryStatus','deliveryCriticality'
        ]
    };
    markPaymentReceived @Common.SideEffects: {
        TargetProperties: [
            'paymentStatus'
        ]
    };

};
annotate CatalogService.Orders with{
 
    File
    @Core.ContentDisposition.Filename:filename;
 
      filetype @Core.IsMediaType;
 
} ;