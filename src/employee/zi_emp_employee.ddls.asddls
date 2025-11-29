@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Basic Info'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_EMP_EMPLOYEE
  as select from zemp_employee
  association [1..1] to ZI_EMP_ADDRESS as _Address on $projection.Emplid = _Address.Emplid
  association [1..1] to ZI_EMP_CONTACT as _Contact on $projection.Emplid = _Contact.Emplid
{
  key emplid                               as Emplid,
      fname                                as Fname,
      lname                                as Lname,
      gender                               as Gender,
      designation                          as Designation,
      concat_with_space( fname, lname, 1 ) as Fullname,
      _Address,
      _Contact


}
