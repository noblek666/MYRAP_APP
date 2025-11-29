@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Address Info'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_EMP_ADDRESS as select from zemp_address
association [1..1] to I_CountryVH as _Country on $projection.Country = _Country.Country
association [1..1] to ZI_EMP_COUNTRY as _logo on $projection.Country = _logo.Country

{
    key emplid as Emplid,
    street as Street,
    city as City,
    country as Country,
      _Country.Description as CountryName,
    _logo.LogoUrl as CountryLogoUrl,
    _logo.LogoUrl as CountryWebUrl
    
}
