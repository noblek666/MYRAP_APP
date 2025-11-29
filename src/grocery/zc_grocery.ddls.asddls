@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@EndUserText.label: 'Projection View for ZR_GROCERY'
@Search: { searchable: true }
define root view entity ZC_GROCERY
  provider contract transactional_query
  as projection on ZR_GROCERY
{
  key ID,
      @Search.defaultSearchElement: true
      Product,
      @Search.defaultSearchElement: true
      Category,
      @Search.defaultSearchElement: true
      Brand,
      Price,
      Currency,
      Quantity,
      @Search.defaultSearchElement: true
      Purchasedate,
      @Search.defaultSearchElement: true
      Expirationdate,
      @Search.defaultSearchElement: true
      Expired,
      @Search.defaultSearchElement: true
      Rating,
      Note,
      Createdat,
      Locallastchanged

}
