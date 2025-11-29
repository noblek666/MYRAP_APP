@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Employee Project'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true

define view entity ZC_EMP_PROJECT as select from ZI_EMP_PROJECT
association to parent ZC_EMP_EMPLOYEE as _Employee on $projection.Emplid = _Employee.Emplid
composition [1..*] of ZC_EMP_SKILL as _Skill 
{
    key Emplid,
    key Projid,
    ProjectName,
    ProjectType,
    IsCurrent,
    Duration,
    _Employee,
    _Skill 
    
}
