    @AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Employee Basic Info'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true
define root view entity ZC_EMP_EMPLOYEE
  as select from ZI_EMP_EMPLOYEE
  composition [1..*] of ZC_EMP_PROJECT as _project
{
  key Emplid,
      Fname,
      Lname,
      Gender,
      Designation,
      Fullname,
      /* Associations */

      _Contact.PhoneNum,
      _Contact.AltPhoneNum,
      _Contact.EmailId,
      _Contact.AltEmailId,


      // Address Info
      _Address.Street,
      _Address.City,
      @ObjectModel.text.element: ['CountryName']
      _Address.Country,
      _Address.CountryName,
      @Semantics.imageUrl: true
      _Address.CountryLogoUrl,

      _Address.CountryWebUrl as CountryWebUrl,


      _project // Make association public
}
