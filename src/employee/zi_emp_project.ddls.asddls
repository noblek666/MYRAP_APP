@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Project Info'

define view entity ZI_EMP_PROJECT as select from zemp_project
{
    key emplid as Emplid,
    key projid as Projid,
    project_name as ProjectName,
    project_type as ProjectType,    
    is_current as IsCurrent,
    duration as Duration
}
