CLASS zemp_table_data_generator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zemp_table_data_generator IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: lt_empl    TYPE STANDARD TABLE OF zemp_employee,
          lt_addr    TYPE STANDARD TABLE OF zemp_address,
          lt_cont    TYPE STANDARD TABLE OF zemp_contact,
          lt_proj    TYPE STANDARD TABLE OF zemp_project,
          lt_skill   TYPE STANDARD TABLE OF zemp_skill,
          lt_country TYPE STANDARD TABLE OF zemp_country
          .

    DELETE FROM zemp_employee WHERE 1 = 1 .
    DELETE FROM zemp_address WHERE 1 = 1 .
    DELETE FROM zemp_contact WHERE 1 = 1 .
    DELETE FROM zemp_project WHERE 1 = 1 .
    DELETE FROM zemp_skill WHERE 1 = 1 .
    DELETE FROM zemp_country WHERE 1 = 1 .

    DATA(lv_client) = sy-mandt. " Usually 100 or current client
    "------------------------------------------------------------
    " Employee Master Data
    "------------------------------------------------------------
    lt_empl = VALUE #(
      ( client = lv_client emplid = '1' fname = 'John' lname = 'Miller' gender = 'M' designation = 'Developer' )
      ( client = lv_client emplid = '2' fname = 'Sita' lname = 'Raman' gender = 'F' designation = 'Analyst' )
      ( client = lv_client emplid = '3' fname = 'Arun' lname = 'Kumar' gender = 'M' designation = 'Consultant' )
      ( client = lv_client emplid = '4' fname = 'Mary' lname = 'Fern' gender = 'F' designation = 'Manager' )
      ( client = lv_client emplid = '5' fname = 'Ravi' lname = 'Patel' gender = 'M' designation = 'Architect' )
    ).
    MODIFY zemp_employee FROM TABLE @lt_empl.
    "------------------------------------------------------------
    " Employee Address Data
    "------------------------------------------------------------
    lt_addr = VALUE #(
      ( client = lv_client emplid = '1' street = 'OakStreet1' city = 'Berlin' country = 'DE' )
      ( client = lv_client emplid = '2' street = 'MainRoad2' city = 'Chennai' country = 'IN' )
      ( client = lv_client emplid = '3' street = 'ParkAve3' city = 'London' country = 'US' )
      ( client = lv_client emplid = '4' street = 'LakeView4' city = 'NewYork' country = 'US' )
      ( client = lv_client emplid = '5' street = 'HillTop5' city = 'Toronto' country = 'CA' )
    ).
    MODIFY zemp_address FROM TABLE @lt_addr.
    "------------------------------------------------------------
    " Employee Contact Data
    "------------------------------------------------------------
    lt_cont = VALUE #(
      ( client = lv_client emplid = '1' phone_num = '9876543210' alt_phone_num = '9123456789' email_id = 'john.miller@corp.com' alt_email_id = 'john.alt@corp.com' )
      ( client = lv_client emplid = '2' phone_num = '9988776655' alt_phone_num = '9011223344' email_id = 'sita.raman@corp.com' alt_email_id = 'sita.alt@corp.com' )
      ( client = lv_client emplid = '3' phone_num = '8899776655' alt_phone_num = '9001122334' email_id = 'arun.kumar@corp.com' alt_email_id = 'arun.alt@corp.com' )
      ( client = lv_client emplid = '4' phone_num = '7788996655' alt_phone_num = '9112233445' email_id = 'mary.fern@corp.com' alt_email_id = 'mary.alt@corp.com' )
      ( client = lv_client emplid = '5' phone_num = '6677889900' alt_phone_num = '9223344556' email_id = 'ravi.patel@corp.com' alt_email_id = 'ravi.alt@corp.com' )
    ).
    MODIFY zemp_contact FROM TABLE @lt_cont.
    "------------------------------------------------------------
    " Project Data
    "------------------------------------------------------------
    lt_proj = VALUE #(
      ( client = lv_client emplid = '1' projid = '1' project_name = 'AlphaSystem' project_type = '1' is_current = 'X' duration = '12' )
      ( client = lv_client emplid = '2' projid = '2' project_name = 'BetaAnalytics' project_type = '4' is_current = 'X' duration = '08' )
      ( client = lv_client emplid = '3' projid = '3' project_name = 'GammaCloud' project_type = '2' is_current = ''  duration = '06' )
      ( client = lv_client emplid = '4' projid = '4' project_name = 'DeltaInfra' project_type = '3' is_current = 'X' duration = '24' )
      ( client = lv_client emplid = '5' projid = '5' project_name = 'OmegaCore' project_type = '1' is_current = ''  duration = '18' )
      ( client = lv_client emplid = '1' projid = '6' project_name = 'AlphaSystem 1' project_type = '2' is_current = 'X' duration = '12' )
      ( client = lv_client emplid = '2' projid = '7' project_name = 'BetaAnalytics 1' project_type = '4' is_current = 'X' duration = '08' )
      ( client = lv_client emplid = '3' projid = '8' project_name = 'GammaCloud 1' project_type = '2' is_current = ''  duration = '06' )
      ( client = lv_client emplid = '4' projid = '9' project_name = 'DeltaInfra  1' project_type = '3' is_current = 'X' duration = '24' )
      ( client = lv_client emplid = '5' projid = '10' project_name = 'OmegaCore 1' project_type = '1' is_current = ''  duration = '18' )
        ( client = lv_client emplid = '1' projid = '11' project_name = 'AlphaSystem 3' project_type = '3' is_current = 'X' duration = '12' )
          ( client = lv_client emplid = '1' projid = '12' project_name = 'AlphaSystem 4' project_type = '4' is_current = 'X' duration = '12' )
    ).
    MODIFY zemp_project FROM TABLE @lt_proj.
    "------------------------------------------------------------
    " Skill Data
    "------------------------------------------------------------
    lt_skill = VALUE #(
      ( client = lv_client emplid = '1' projid = '1' skillid = '1' skill_level = 'Expert'       is_primary = 'X' is_certified = 'X' )
      ( client = lv_client emplid = '1' projid = '1' skillid = '2' skill_level = 'Intermediate' is_primary = ''  is_certified = 'X' )
      ( client = lv_client emplid = '2' projid = '2' skillid = '3' skill_level = 'Beginner'     is_primary = 'X' is_certified = ''  )
      ( client = lv_client emplid = '3' projid = '3' skillid = '4' skill_level = 'Advanced'     is_primary = 'X' is_certified = 'X' )
      ( client = lv_client emplid = '4' projid = '4' skillid = '5' skill_level = 'Intermediate' is_primary = ''  is_certified = ''  )
      ( client = lv_client emplid = '5' projid = '5' skillid = '6' skill_level = 'Expert'       is_primary = 'X' is_certified = 'X' )
    ).
    MODIFY zemp_skill FROM TABLE @lt_skill.
    lt_country = VALUE #(
    ( client = lv_client country = 'DE' logo_url = 'https://cdn.countryflags.com/thumbs/germany/flag-800.png' )
    ( client = lv_client country = 'IN' logo_url = 'https://www.countryflags.com/wp-content/uploads/india-flag-png-large.png' )
    ( client = lv_client country = 'US' logo_url = 'https://www.countryflags.com/wp-content/uploads/united-states-of-america-flag-png-large.png' )
    ( client = lv_client country = 'CA' logo_url = 'https://cdn.countryflags.com/thumbs/canada/flag-800.png' )
  ).
    MODIFY zemp_country FROM TABLE @lt_country.
    "------------------------------------------------------------
    " Output message
    "------------------------------------------------------------
    out->write( |Data successfully inserted into ZEMP_* tables.| ).

  ENDMETHOD.
ENDCLASS.
