@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Employee Skill'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true
define view entity ZC_EMP_SKILL as select from ZI_EMP_SKILL
association to parent ZC_EMP_PROJECT as _Project on $projection.Projid = _Project.Projid and $projection.Emplid = _Project.Emplid
{
    key Emplid,
    key Projid,
    key Skillid,
    SkillLevel,
    IsPrimary,
    IsCertified,
    _Project
}
