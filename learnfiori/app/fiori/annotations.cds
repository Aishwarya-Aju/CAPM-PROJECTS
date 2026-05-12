using CatalogService from '../../srv/catalog-service';

annotate CatalogService.Products with @(

    UI.HeaderInfo: {
        TypeName: 'Product',
        TypeNamePlural: 'Products List',
        Title: { Value: productName },
        Description: { Value: category }
    },

    UI.SelectionFields: [
        category,
        status,
        supplier_ID
    ],
UI.PresentationVariant: {
        MaxItems: 20,
        SortOrder: [
            { Property: productName },
            { Property:category},
            { Property: price }
        ],
          Visualizations: ['@UI.LineItem']
    },
    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Value: productName,
            Label: 'Product Name'
        },
        {
            $Type: 'UI.DataField',
            Value: category,
            Label: 'Category'
        },
        {
            $Type: 'UI.DataField',
            Value: price,
            Label: 'Price'
        },
        {
            $Type: 'UI.DataField',
            Value: stock,
            Label: 'Stock'
        },
        {
            $Type: 'UI.DataField',
            Value: status,
            Label: 'Status',
            Criticality: statusCriticality
        }
    ]

);

annotate CatalogService.Products with {

    statusCriticality @Core.Computed;

    category @(
        Common.ValueList: {
            $Type: 'Common.ValueListType',
            CollectionPath: 'Products',
            Parameters: [
                {
                    $Type: 'Common.ValueListParameterInOut',
                    LocalDataProperty: category,
                    ValueListProperty: 'category'
                }
            ]
        },
        Common.ValueListWithFixedValues: true
    );

    status @(
        Common.ValueList: {
            $Type: 'Common.ValueListType',
            CollectionPath: 'Products',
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
    
};

annotate CatalogService.Products with @(

    UI.Facets: [
        {
            $Type: 'UI.ReferenceFacet',
            ID: 'GeneralInfo',
            Label: 'General Information',
            Target: '@UI.FieldGroup#GeneralInfo'
        },
        {
            $Type: 'UI.ReferenceFacet',
            ID: 'SupplierInfo',
            Label: 'Supplier Information',
            Target: '@UI.FieldGroup#SupplierInfo'
        }
    ],

    UI.FieldGroup #GeneralInfo: {
        $Type: 'UI.FieldGroupType',
        Data: [
            {
                $Type: 'UI.DataField',
                Label: 'Product Name',
                Value: productName
            },
            {
                $Type: 'UI.DataField',
                Label: 'Category',
                Value: category
            },
            {
                $Type: 'UI.DataField',
                Label: 'Price',
                Value: price
            },
            {
                $Type: 'UI.DataField',
                Label: 'Stock',
                Value: stock
            },
            {
                $Type: 'UI.DataField',
                Label: 'Status',
                Value: status,
                Criticality: statusCriticality
            }
        ]
    },

    UI.FieldGroup #SupplierInfo: {
        $Type: 'UI.FieldGroupType',
        Data: [
            {
                $Type: 'UI.DataField',
                Label: 'Supplier ID',
                Value: supplier_ID
            }
        ]
    }


);