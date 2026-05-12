using CatalogService as service from '../../srv/service';
annotate service.Products with @(
    UI.HeaderInfo:{
        TypeName: 'Product',
        TypeNamePlural:'Products',
        Title:{Value : productName},
        Description:{Value:description}
    },
 UI.SelectionFields : [productName,category,status],
 UI.PresentationVariant:{
    Visualizations :['@UI.LineItem'],
    MaxItems:2
 },
 UI.LineItem : [
    {
            $Type : 'UI.DataFieldForAction',
            Action :'CatalogService.markAsOutOfStock',
            Label : 'Out Of Stock',
            Inline:true
        },
        {
                $Type : 'UI.DataField',
            Label : 'productName',
            Value : productName,
        },
              {
            $Type : 'UI.DataField',
            Label : 'price',
            Value : price,
        },
        {
            $Type : 'UI.DataField',
            Label : 'stock',
            Value : stock,
        },
        {
            $Type : 'UI.DataField',
            Label : 'status',
            Value : status,
            Criticality : statusCriticality
        }
        
    ],

       UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Supplier Details',
            Target: '@UI.FieldGroup#SupplierInfo'
        }
    ],

     UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'productName',
                Value : productName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'description',
                Value : description,
            },
            {
                $Type : 'UI.DataField',
                Label : 'price',
                Value : price,
            },
            {
                $Type : 'UI.DataField',
                Label : 'stock',
                Value : stock,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status',
                Value : status,
            },
        ],
    },
    UI.FieldGroup#SupplierInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Supplier ID',
                Value : supplier_ID,
            },
             {
            $Type : 'UI.DataField',
            Label : 'Supplier Name',
            Value : supplier.supplierName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Supplier City',
            Value : supplier.city,
        }
        ],
    },
   
);

annotate service.Products with {
     statusCriticality @Core.Computed;
    category @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Categories',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : category_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
        ],
    }
};

annotate service.Products with {
    supplier @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Suppliers',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : supplier_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'supplierName',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'city',
            },
        ],
    }
};

