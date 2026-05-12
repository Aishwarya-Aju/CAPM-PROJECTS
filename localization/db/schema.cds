namespace loc.db;
@odata.draft.enabled
entity BookShop{
   key ID : Integer;
   title : localized String(100) @title: '{i18n>title}';
   author :localized String(100);
   stock : Integer;
}
