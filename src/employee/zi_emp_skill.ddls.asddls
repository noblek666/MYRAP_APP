@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Skill'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_EMP_SKILL as select from zemp_skill
{
    key emplid as Emplid,
    key projid as Projid,
    key skillid as Skillid,
    skill_level as SkillLevel,
    is_primary as IsPrimary,
    is_certified as IsCertified
}
