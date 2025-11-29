@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Contact'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_EMP_CONTACT as select from zemp_contact
{
    key emplid as Emplid,
    phone_num as PhoneNum,
    alt_phone_num as AltPhoneNum,
    email_id as EmailId,
    alt_email_id as AltEmailId
}
