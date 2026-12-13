prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.6'
,p_default_workspace_id=>5002744686429769239
,p_default_application_id=>13379
,p_default_id_offset=>0
,p_default_owner=>'MX_A427_PLSQL_S23'
);
end;
/
 
prompt APPLICATION 13379 - Domigo
--
-- Application Export:
--   Application:     13379
--   Name:            Domigo
--   Date and Time:   09:58 Saturday December 12, 2026
--   Exported By:     MX_A427_PLSQL_S23
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     20
--       Items:                   33
--       Processes:               21
--       Regions:                 46
--       Buttons:                 32
--       Dynamic Actions:          6
--     Shared Components:
--       Logic:
--         Build Options:          3
--       Navigation:
--         Lists:                  4
--         Breadcrumbs:            1
--           Entries:              8
--       Security:
--         Authentication:         1
--         Authorization:          1
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                  12
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.1.6
--   Instance ID:     9274878874433760
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'MX_A427_PLSQL_S23')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Domigo')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'DOMIGO')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'DCA8C73AEA982FDDDAB2E37E7FDF39BC8035E9FAC52B3926E2D84E52989F4B30'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(5840470938069374042)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'Domigo'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_runtime_api_usage=>'T'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Domigo'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212095312Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461387085926
,p_version_scn=>'51404610864484'
,p_print_server_type=>'NATIVE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(5840471775242374059)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2469215554099805162
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(5840472507615374115)
,p_nav_bar_list_template_id=>2849019392706229583
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840466838331374017)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840468057702374023)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840468320917374025)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840468685485374027)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840467783967374022)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840467463849374020)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840469529132374032)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840467133593374019)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840470494427374037)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840466513596374011)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840470149078374035)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG')).to_clob
,p_version_scn=>'SH256:tNGqNT-VaoKqWOwKbAdEqb6C0QO-GMcYRZJLXjScHMo'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840469878684374033)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840469230699374030)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5840468932895374029)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085924Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5840472507615374115)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:SdHOX945GyflerJ0m-z8ITLK6qdTUZP3fksIBfnO_Eo'
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840664956433377476)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'About'
,p_static_id=>'about'
,p_list_item_icon=>'fa-question-circle-o'
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(5840475632134374142)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840666515203377486)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'About Page'
,p_static_id=>'about-page'
,p_list_item_link_target=>'f?p=&APP_ID.:10020:&APP_SESSION.::&DEBUG.:10020::'
,p_list_item_icon=>'fa-info-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(5840664956433377476)
,p_required_patch=>wwv_flow_imp.id(5840475632134374142)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840666864335377487)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840666084744377484)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_parent_list_item_id=>wwv_flow_imp.id(5840664956433377476)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840667446768377492)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'---'
,p_static_id=>'list_item-2'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(5840666864335377487)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840665554259377482)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Page Help'
,p_static_id=>'page-help'
,p_list_item_link_target=>'f?p=&APP_ID.:10021:&APP_SESSION.::&DEBUG.::P10021_PAGE_ID:&APP_PAGE_ID.'
,p_list_item_icon=>'fa-question-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(5840664956433377476)
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(5840475632134374142)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840667910696377494)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(5840666864335377487)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5840471775242374059)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:HE13LkfbS3eLAAPS1dqaKQSlTa0_DdItwxeIiL72yt4'
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095248Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840668574834377497)
,p_list_item_display_sequence=>10000
,p_list_item_link_text=>'Administration'
,p_static_id=>'administration'
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-user-wrench'
,p_security_scheme=>wwv_flow_imp.id(5840476442520374149)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840488740324374237)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085927Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085927Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840541685740375611)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Marca Sucursales'
,p_static_id=>'marca-sucursales'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-layout-header-sidebar-left'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085940Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840578982108376110)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Pedidos y detalles'
,p_static_id=>'pedidos-y-detalles'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-layout-header-sidebar-left'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840504611855374640)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Productos'
,p_static_id=>'productos'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085931Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085931Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840519420304375062)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Promociones'
,p_static_id=>'promociones'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085935Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5839874653499102874)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Repartidores'
,p_static_id=>'repartidores'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'13'
,p_created_on=>wwv_flow_imp.dz('20261212095147Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095147Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840848803304694351)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>unistr('Rese\00F1as')
,p_static_id=>unistr('rese\00F1as')
,p_list_item_link_target=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'15'
,p_created_on=>wwv_flow_imp.dz('20261212095248Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095248Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840534997453375477)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Soporte'
,p_static_id=>'soporte'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840490291421374248)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Usuarios'
,p_static_id=>'usuarios'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085927Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085927Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/navigation/lists/page_navigation
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5840652701705377392)
,p_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_version_scn=>'SH256:65YX-wb0HnfPX1nJKk7PUGBHpXLE9WbqbtihqLLy7uI'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840655296025377402)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Marca Sucursales'
,p_static_id=>'marca-sucursales'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:RP::'
,p_list_item_icon=>'fa-layout-header-sidebar-left'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840655700576377403)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Pedidos y detalles'
,p_static_id=>'pedidos-y-detalles'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-layout-header-sidebar-left'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840653744120377396)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Productos'
,p_static_id=>'productos'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840654253769377398)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Promociones'
,p_static_id=>'promociones'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840654713652377400)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Soporte'
,p_static_id=>'soporte'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840653219393377394)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Usuarios'
,p_static_id=>'usuarios'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/navigation/lists/user_interface
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5840669743983377501)
,p_name=>'User Interface'
,p_static_id=>'user-interface'
,p_required_patch=>wwv_flow_imp.id(5840475777585374142)
,p_version_scn=>'SH256:TEHQI3W-evOu5t7srXTUWfuXODpW2jafK7fobqw9eKU'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5840670215417377503)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Theme Style Selection'
,p_static_id=>'theme-style-selection'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:10010::'
,p_list_item_icon=>'fa-paint-brush'
,p_list_text_01=>'Set the default application look and feel'
,p_required_patch=>wwv_flow_imp.id(5840475777585374142)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC9D5BCF244519C76B5E144808E2C2060F2406E5B07BA1172488265CB884189568DC6F2057022E2EF10E41C2120E7A670491D52B3EC2120D6A';
wwv_flow_imp.g_varchar2_table(2) := '0C61BD20F140C2855E80883126ABB02EE062487617D9B17E355D33D5D355DD75ECEEE977363CD3D555CFF37F4EFFAEEE77E67D871DB1FDB7AD404205B6044A28DE10A6B3219CB6F81C964063AB464BA1C6B2341F4B20551CC312686CD5A88A621EB61C37';
wwv_flow_imp.g_varchar2_table(3) := 'ABD11C3B083470D97A71EFE7640338DEEC6A8F330E020D5CB65EDC6776E2C7C71E5BDB8F2B0781FA713E292F19F8B8891C8C26D0F89ABF89E5AF57319E83C3E53E2102B9CA3F5C71EBF42879E6CABDA4CF05F68408B44848EC06BE54A9E63AA4946C7A04';
wwv_flow_imp.g_varchar2_table(4) := '6A5C8C8D89CEBAA714B415BC1870ABD7CEC5F00AAD20A747A0556ED1239F824671C107383AEA610CB704F2AE7B9D3213E48277254C450F02D50B671A0F35CE1A9137D84829E31D7F996E7910C8AF70DE7974E471E8B19F5D7FE8FB52384AB9E7B1A7BEBA';
wwv_flow_imp.g_varchar2_table(5) := '2E872D73EB3ADEE78F36F1BD6D73C6D182A56A226BC1B1513EBFF634CC724D7810C8CF556B1E2DECBAFBE1A70E1C7EE4A70F7EFBD1A3CF1F7EF4E8FC82F9F9572E382F85A394F97CF6F3DD2EAA26B2161CEF9135A25E08B5F3EB4E4EAD7A33B311A835C4';
wwv_flow_imp.g_varchar2_table(6) := '357691B826CCCECEEC79319B1F91611D68C390EB6DCBBB666D4EA6B25ED48CDA1D7EE4E8FCB0BC001196F289ABE22A82A59B7E0854B9D3C42171195E2B612A93E5A11EF6727A3B9085844C083B7816228129FC2A6E10485915690849915C0C718A04541A';
wwv_flow_imp.g_varchar2_table(7) := 'D4AFF665A290BB13B5A6E6D10E02E2370814601510994A442615603252D5800B2C40B558B2B2E6AAF6C51C2C800D022D2672BDEADB155B6B2ECC6171022EB086EA408C9224E259935E94AA5D0102CD0401C7DEAEDCA5CE5182B2E8CB081B6E1A8C5AAA96';
wwv_flow_imp.g_varchar2_table(8) := '1EC8061FA017F4C4F4D508D15C0C184BFC006D0FD5BB1FFE890AD843D5AA52B6D465D1AD090D3CA9335E27919E4F0D2F3B81663BB30753831ACC3E5755AB04725DE5155CF2A1446FB21288873659B4A01FCF93AB92134006DF091740B200D54EB7391464';
wwv_flow_imp.g_varchar2_table(9) := '7AEA4D5B91F1775EB21108F28CE281B9EA9A2C9688FDD76ADBBA18EBB1473BF9607DF891A3D9EE12990824AB2A03EBB10C6E573214162B1E310C161FDBCA4D30F6280C6ABD4ACB240B8172327A1405F6086245B2B40678B82AA272B7FC0C7201BCCA6471';
wwv_flow_imp.g_varchar2_table(10) := '1EF23A135908348A5B9770FE2BBC90D280C2A1B5C0BB1EA8C32E87793A810ECB0FF25AE2DC054B61251F4B4164D40756BBD02AAAD0CBC17F07921E576EB6A35505424BBEB21C7AE4DA8542E27212A8C117579D6A0F6421AEB7BA435740F638F92D172781';
wwv_flow_imp.g_varchar2_table(11) := '7C92B36D813E76561D1741ADCAF9276531F383A622F65093D41E3A09E413FBCE6CE70BA9355ADA0FDC419F7C97B1F635E8A126A93D7412C85EA31E32B23BDE65B3FDD5793E9B27DDC6020934AF3772E2CF3FF564FB3C5BAB7341D792AA7D12689549FD2F';
wwv_flow_imp.g_varchar2_table(12) := '046418ABA5EDA8B502B38C9F44B53AF25EACF7D2DB4C2906EE40CAC6F2D2DF156371BE9C9A2D477D0E42BDCE3D7EDB3814B3CF7CEBBE3211A80E3AD4D9303476794D21810B73A8CABAFD4613E803E2FDEBDDB0AB959432AE503671B4392448A96E34817C';
wwv_flow_imp.g_varchar2_table(13) := '9DE62FE3EEA5A46FCD43F57C37031B6E7102D99CA6CDE5A7645A3CBBDB7A03093440C34239EB0A31178E0BDF9CEFC9D7640874EEEC19F1EE3BA7CD1256E3EE5BDEDBA7DE70D8DA21DCBE2A7DC7E1DCB933025FD86B95EEE8B466E0B101DC980804B4AB4F';
wwv_flow_imp.g_varchar2_table(14) := '8640A4F7EE7F4FAB06315E49F7A5F8DED9B3025B3B0157488CD0F9CFA9934A9F735F8134D8E10BD176DDD169CDD463194F0681D2189A669D5A1C212EBCE86271C9A597099AC3551E82F8E1BD572AF52E12411E7450D6368CBB4493073D62BCE44397311C';
wwv_flow_imp.g_varchar2_table(15) := '4632F0C8ECB541A034E434EB3CB5A43134289444904F130282D0F0F588D6C983CDBA8EEB9C9D8735622346C68389D9FDC820CC5E1B048A441B99190DFAE04517A99DC8460457B810C224D1BA1EC4620E12A0CBD847201E7AD8111BE36EC9D0E56E277E1A';
wwv_flow_imp.g_varchar2_table(16) := '1DA14C8E4054856671D44D67EC23104393CFA6CF9A3F0916083A86303BF31A5FE00CF6DA118A07813A283858666EC710C1BDEAB762EE5EE6D8CFBAAE05F1EA33ABB37A7557F39B32F2205007053725D3C034788EE2F6A344FE74572ACDC0B04A85118DEB';
wwv_flow_imp.g_varchar2_table(17) := '41A068EC71197A5EEA1087C0B9F568D173CC6FA55E81DD43A07ADED633FDE3FFDECBF7887DD77D4ADCFCB91B9530C600229D3CF10F917A4B036B2AB2634FC4F372B51B6FE42CE4812090E5E6CFDF28F65F778DD87BC51E25FBAFBF467CFDB62F2A52911C';
wwv_flow_imp.g_varchar2_table(18) := '3B13C738C95CDB807B6066CF2A7D078102A25230B95E4AA4D81D1BCF399A3CFBE5CED3B0A8CAB11F52C9DD09DDA85D48E1A897860BEB848F6A40C97CE0AC71D8262BBF0E02D92CFA98CB9AA277C07A478120C2F885D3536FBE2D1061FCDB2749C4A9B661';
wwv_flow_imp.g_varchar2_table(19) := 'EC2D55D18BE99BC0A54BA9F067E97FDA2C26F28FE71EC8F2C2EF5E14CF3CFB1B252FFCFE4581E8F3975F7D4D9C7AEB2D812EBB904E3D9417DA2EE3B109552C281338C3DFC637231FC38C99647B3CFA5674EAADB715593862B1FFDAABC5FE6B3F290E7EE9';
wwv_flow_imp.g_varchar2_table(20) := '803C5ECD9478E5D5BF29D13ADA565D8C4A631C2FFED9C7C45BCF7664B7B098846C3673C19B77EC12BAC9362DD6F4E754ACEF97A4B9F7D0EDE2E91F1E111CEF3DF40D71F0CB07D498390442A18B60CBF313639BE8B50B2FBCD8B6EC39174E877A8B3DDD44';
wwv_flow_imp.g_varchar2_table(21) := 'AA0513283C9DC8C812CDF4C7193419A2ACC3D15CD69887149003D24022E65C02A1D0C5061D9E85C0626C0A73AC3117F6310616A6A4D1A174BF82099496CEAA3061898569E3858F335C24329B0B6920053621820DB6D840143019238C9963AC3FA0653C84';
wwv_flow_imp.g_varchar2_table(22) := 'E4EA972BF66002B98042E7C3120BD3D6B170E5AF93C86C2E04E8DA713496ED882D18AC411885FDCEE9E52F9B411E88CCFA546530028516347C0F5A785827118D6685C64300C62902065860808D30DE0DE421CF9DD8C660DCA7C4ED418B084D1231C3F30B';
wwv_flow_imp.g_varchar2_table(23) := '8D675C9348276081A9B16AE489C4D458CB632B4E7C1797F891839DD6B87C4093017C9CA4EB40228DC2F30BE346D91B1368F909981049699B38E6582D46BEB4E2E46A42AB136BE0E9B7B0709FD6404A4FF27C820F73A7E03CA768ECF7CE9CCD09DB235638';
wwv_flow_imp.g_varchar2_table(24) := '110D026D081322CBA99F4D5E7EEDEF4B84F0722D4DAD8397FFBAC0E6CF77AC0AA39C4CEBBB41A0DCE51C65B5044D46724777EC57C7C5B15F1F57B0BC81A9061E2F69EDF370D0A992D6778340754FC989A5C5550F469EA5C4A3DF48BCEAA38B3FDFD18D96';
wwv_flow_imp.g_varchar2_table(25) := 'B0D9FE33773640B54FC66D92B94C6DAE8AAC3909949C584AC71BA9CE3CBE53A761D498F8F8C7AE149FBDE1D36A1762C76828444E80C5AE06361209936E96DCB4F0109C040A872A69E157191E94F9C5B075D1CF3F4478D30D9F11EC44EC42349EB9140103';
wwv_flow_imp.g_varchar2_table(26) := '2C8803B6C6E26392F538382746AD93FD98F5A2ED88AE5A4E27905F6F2B77E50E3406A2F0FC6113D3F3C1DB6E5D92E8074F3E6D2EADC61D79B1E3600B7920A4491E0D628B83187D6F6F1A67CCC774020DC0FAB682F226DE95577D4298A23FCE30ED2011BB';
wwv_flow_imp.g_varchar2_table(27) := '0644B8FD3B47043B89B96EFC5E596D1A7D8883300603AC9A923CC1A719036362934BEA8F1E396EB4547DF72250A5DBC8D735DF501CE9C44DF2760601D841D8496E97448218900981205A98D7C21C3607BF72ABB849628C34BDB261553BB417812ADD4640';
wwv_flow_imp.g_varchar2_table(28) := 'AEF986E2882720003B0884204CC80199104D188ECC23E8403A65231FCA39DF58A91A581DA2D2F0225014F28619F1131A21EFBB6EF1E73C1CB5E83FEFE15759D1998CA85BC8CC75B7F64AB37F02A5D0DD2BA57425FE9C875FB0D7C23972C5157BD2C10B21';
wwv_flow_imp.g_varchar2_table(29) := 'CCA271D31AD23F81E2338D2ED16618A615268D06F1150A2750BCAF72967D562FADCFAA06F6CFCA5C496470A8BC9679190581924B2401787F851215FF0D40579F71DE213A36DE1FEA503596131C1A28D987B2E6608E8240AA44EA8590C2857778B1E2BD17';
wwv_flow_imp.g_varchar2_table(30) := '8E834B555C15C75A5EFCB508F3BCF1C93197982E4331D742F433AF8C46412015714405784717F27045D318F397C614E6502F557195FBB5BCF6ECFD88FA932376CC9C5FD4D0E25285D1F6B216629B6A636D3C046A84E69A58A4CB15CCE74D90879D87C6B8';
wwv_flow_imp.g_varchar2_table(31) := '2CC6367FB9241131131739900BE35C629229057351E976840D24D05C7D952F5730A9F1F140DCCE93ABCC44B1261D95C733316B12914B9D441D006BEE96A7002F4F9A8350D40E38E560A308B47ECB823CFAC1546513F4125A4E3778A3D08D09BB2D24E233';
wwv_flow_imp.g_varchar2_table(32) := '326EBF9068754BF30458876D4D29CFAFC4ACBBEC9140EBAE6DE7AD15507F6F65DEB27CC943836CDE72CDD9A20EF1C9EDD7DC8D72C555C78924651DA471363202B52749A1D975B8721B99B44C403A96FFF9AF931C4629E4A472BBD4E34BC8CD3299E30132';
wwv_flow_imp.g_varchar2_table(33) := '1B1981BA2BB0BEEBD8AE7E1385DB1EB707732EC7D8D5374DD298876372433AE3339336C79D8619152ABF3502A939F592D1912F94AB231DF66D663C98D2480D71E2F593E244A65DC855267C687F109718F4F9A48E55E16B045273EA6580545D1D8908855D';
wwv_flow_imp.g_varchar2_table(34) := '87F7876820CF22E6ADE1C4EB6F4420FA99FCE1A53F29459E67104E886149A2A16A4B2085A446A0423E7A85853CEC3A3CF7401E9E9BB82D3026903FBEF4670E454463F33C83347EC23A77A688DF2141378B401D5730573AE4A1A0EC0090873102899863AC';
wwv_flow_imp.g_varchar2_table(35) := '770AC6B944636A1F1A9718F41CB14170BD3685E326106855E796DB1C8DE17681B2BA6559FE974AEC0AACB353E886739E2A6081098EF6C1580B732B12FD5B4F4FE2B859046A2939B72C966914BB0D639B402EE669788E076A30C00213DF1C6D028916B7D1';
wwv_flow_imp.g_varchar2_table(36) := '79FB179577ECB236EC7EE7EA57F12808540F29AD1C8B26B93120976EF433BF7C4EB07BB8B5DB57B03D2631D00213923076093AAC69B2336E48CE6234C0734CD4193E0A02D543CA91643B068DA699F865F78008ED16F555DEEB39F6EC73025B56C00293F1';
wwv_flow_imp.g_varchar2_table(37) := 'E6491A634741A0218A4EC3693C3B16444088E34DCB978B33CF7748734478AF07C1965B2258CC6FA67019D923F7A1D6A809E493803D75BF591A6FFE948415DF016D7EB9B8FEE271E6F89E68743471B0E596C8DC14C54DAD55B6990854A6D53E09AC52891F';
wwv_flow_imp.g_varchar2_table(38) := '4124DEB351BB89FC2C0A82683408C59839762C74A64E1CF2B58AA5CD9908D457AB9B6959725A2AD5061E21B29B40260802A14C618E35746AB8F2C43B06A93BEEFF3A32B1D43013812C65B138B368754F75E0E8657608C4D660E5A4A3364A27F245C7E063';
wwv_flow_imp.g_varchar2_table(39) := 'CE2E06117D749D3A210E9D20B68570E07204CAD5304F1C88C32E612BCB58E68831993C24E3591354BB250D2C894076D7F6D9EE44D0B0D8865F14007988C59787D5D02AAEA85DF3DDF1A6153889400DD76A42BD74C76DD5B0D8C657C6EA613569F1B55A1C';
wwv_flow_imp.g_varchar2_table(40) := 'EDC815B56BBE3B91B4024713E87FE282BF34820B8D253EEB86EBED446C05D29A104DA0D8706B76A184AB19973A196550D1C9FA6463DD0C3C3D0E4B20CF20FB559B0B51D4A14F4BF30590B6BF74C7B121049A257D874D77197AD250DD542F3D392CEF6641';
wwv_flow_imp.g_varchar2_table(41) := 'A059B8A327EFFB66F319281CC6D3629EE56B7E3D9D39D4AA22A5F4BF827038186CBABB97EEC017048A2C8A345B7C357B91D4DD411771D7092AB345676C6111538ACC67475ACD67AC56B9335C930581D6267D4F67F3594102B983F68DCF5F6FE6AFBADB34';
wwv_flow_imp.g_varchar2_table(42) := '3BDA9044A0F3F3F3BF9D463D3BAA94926441E894B0B46D5A0F672289403F7EE0AE823B90E8990F05360000030B49444154E75FE9068F7C734BEB6186FF6FBCACFF6693A8B5C1AD8B16826FD854D7F38F473A493B10F8F3F3F387384E53E4E531CDC4B265';
wwv_flow_imp.g_varchar2_table(43) := '954C20B64059E6CDDE85B295B35FA0D4FDF1F1EFDD917CF1271388924D61174A6D0675E85BE4851BEF32C3ED0BE75908C42E04D8A8A5A3DA1DCBA34C2D85F439761F8A92854000890446A71442F9F679E9C5894F20F974A2499FD0ABF5E8B31148313A32';
wwv_flow_imp.g_varchar2_table(44) := 'B0D0428C920BA149989D48B135717CC6B247AA573EBA1E3AD908842F0293B528FE402D7DE06E5CE2C36A57E033D14B2ED2FD717A94D359560211D8141EA8C9A388F890AC88E3056889DE6427100FD4E7CFCF6F5984BC7D1D4B05E809BDC91D4F3B81A2AE';
wwv_flow_imp.g_varchar2_table(45) := '989920500266CB6C0D582AB4AE6F17932B204B7C9C5ED09364300B403B81A4778B4DC7D4C288809FB8FFCE5B5A7F3A8B226887FBEDF2AA02F281991ED08BD564DE513B8132F8520F6D32910C505B88900AC89AABDA87D844E81627103191C8E3F7DF396B';
wwv_flow_imp.g_varchar2_table(46) := 'DD8D50DC4A5205E4DEAF6E57D49A9A2781D57E89D87DABE885403A1192223945247985E879D7D11DB6CB62F7CD93F15CCC147116B7AB6F657A1B650E7425E6B89AAA0EBD12A8F2291491E407799089073C17A1CCB0B764D2D51342D6E5B8901720B5A386';
wwv_flow_imp.g_varchar2_table(47) := '4FDC7FC72DABE71CB9BA52758E72D5731002995991B822D403773C4431DE9FEDECD3329BCDBFA64518633D177DDC59E14663E48CA7054BD7421FA9113B0D35A376662D6BE30E86F8D1AC86683DC944A08E68ADAED726AB8CF80B012D3FBAEFAE5F1491EF';
wwv_flow_imp.g_varchar2_table(48) := '16C22D10AFAE853EAE55CD7D5AD5D3AD90672513817A8A364FCE6E940CD7811B7C9A2B99083491E24CE43AE8B31B132250F9ED23D4838FBE8F4E3721F2A074FB696AB41368B8B89A9176CE94DF3E423DF8E8FBE874A62E2250BA41BD34DA091415D746B1';
wwv_flow_imp.g_varchar2_table(49) := 'CEAB485B257705DA09E4B66B5989625D0BDE3496A67A591520D0341A9E3B8BA95E565B02E566CA08F0CCDDCE1C97086D4BA01255AD30E39B176F896B73B733C7ACE5962D817257D4C08B6F5EBCA5E1BE97E1AE2350DAB5DD4B4F46EEA41EDE280814DAD4';
wwv_flow_imp.g_varchar2_table(50) := '507D33E5CDB9B6CDA8C73BCE46A03E9BBA25C17808F57F000000FFFF11A0CFF100000006494441540300FC5E119A5FF398810000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5840473947858374138)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC9D3BAC254799C7FB8EB4F64A68EDF5E2651F9656EC02F204BB01926D56902021C423C12999458A8444464882444664091220233589012124';
wwv_flow_imp.g_varchar2_table(2) := '9211AF91082018CB182124F3B0068FC766101E82A17F7DCF77CFD7DD55DD55D555D5D5DD359A3A555D8FEFF1AFEFFF559D3373EFB9F6B92F7DF5412D15833C31F0B5E262ED5A33FCF360D8519FB78BC04561A697175C63028C301B7514066A4A73B6EE7B';
wwv_flow_imp.g_varchar2_table(3) := '79019772B742648F09309252288851CDB2057A54252364CBEBB0E190D0D295217620C08CF36B391075AFD67262065BE7E15860AC80432CD39DB1EA4F5C4E80951DE8BBE3F3B49DB9F310AF10B8DB816FD2D2E50498145F07632070ACF09EA77B0C4C4546';
wwv_flow_imp.g_varchar2_table(4) := '5602E4754D5C5C526FCF627F6F4BF3312FDDB31220AF6BFEA1305EB13D8BC73ECCF56CC7C749AA06BA9198009326CFEDCCBEC703376CDFA08CBDD3113409999E381663ED494C804993AD461D622070C3A260B350484ED353475062022C44BA2ECF878047';
wwv_flow_imp.g_varchar2_table(5) := 'A4794C9DB73FAAB07975C319950043448EFABC38AD070A085C166B9B2A0162217978392BA7F240FC774B8095134BE0766C6859B278B7ED9CAD7F1966BB2580DFFEF883EBBF62D94615B77A068099E109776C3B67EBB78B32D9309CBD5B020C1D9D7EF607';
wwv_flow_imp.g_varchar2_table(6) := 'D77FC5B4057B1B2D011F171B2A01F6167985F8E3927D4B3075BB0470A1770908CFD890335072EADACAF61446008F2DF2983A1383AB0EE70C949CBA5605D543796104A85B34B7773BE1FD9C9BD9C60B23404ABFF721BBA608F6315E1AD82D01E24104E085';
wwv_flow_imp.g_varchar2_table(7) := '95C3B3201E00BB25403C880A0B7ECC89CAEEA8C2B06E5365B704D8D42ECC189B3644779D2A8CC86A3C2B018C1095D579BC104D8BBFC6B312A0C35AE784AE635F2FD51B2B0295005668EAC01110A804E876591F8A5D477D390802950007D9E8EAA619814A';
wwv_flow_imp.g_varchar2_table(8) := '00332EEBF5D6C3282BF6950059E1765016EBFD78255207F6DC4B5C02140F7AACE89A83B580F103B9BA04EDB8042806749B21C53374C95ED6B50108C4254080016996D4404F83EBFEA4EE9400FBDBA8EA9107021EF96F9A001E823CCC2B72AAEDD254A4B1';
wwv_flow_imp.g_varchar2_table(9) := '7B352A56BC796CE634013C04C5D993780A2F1A3F8B6261EFA7B5CEEE21106FFB7B62A71EA60930B532C9987F18DA30F397347068B18081BC4D3F9E50DE21268511C02D4A4EDBD14D4EB6275A49A769D4D1F5467949E64414EB5A2127031342D02A89F7F7';
wwv_flow_imp.g_varchar2_table(10) := '64AE8B406F02948081877F2E1838CE49A8B504501D51D8C4340F3CBD0990300C36816D35725F087813605FEEE7F2E6949272658F5C6EED404F2540964D3C45FE8907595456254E08540238C15427ED15814A00C3CED6446D0085AED34146732FA512C0B0';
wwv_flow_imp.g_varchar2_table(11) := '933BDC678397015D3BCC0C950035DA039850EE125FCB0A26409A7473EFCDBBCD6BAFFEB6A1EEC08AAC06B93DF99D92652F29646A8BEEDCFE6387C9FDB7FFAABBF3B45327A019F9F9093063D01975E789E7250EAD7B6FDDED66511358DD43C417E4228E3A';
wwv_flow_imp.g_varchar2_table(12) := '867C64204B6452C72C04FFDFDE7EBB132975F790EB2572021A993D233F3F01660C1A3910B9E31DFFF4E89544028B00BBEA88D088291FDBB051CCD2B2A56F49AD83DF47CECA5BE863EAECDCFC04983529ED84773CF268A303890023D062698D251F9BB04D';
wwv_flow_imp.g_varchar2_table(13) := 'ECC26664CBF3D27A18FC4EF24F87F2A95A6AC2787D32C16355D2530001F2E71302890D17100834024E9E97D64BE5630B365DDA71D111169997CFCB5F83821FB5A9B72AB57C7C18940208108BF603CF661E09A81249D00FFEA60DFE471A6C9D71C77918F9';
wwv_flow_imp.g_varchar2_table(14) := 'FAAE0F06B1E4AF10BFCE7EDB261640009B69E9FBD9780240349175637E1212221F1BC41E6C43863C1B6B8FFC41F07BCB372A35777A987216305A949746872600BB4080FDC3C30FD3EC8A0E90AE63EA65B479E3C943F93AFB0E6713A0D2874DAC95676BED';
wwv_flow_imp.g_varchar2_table(15) := '112FDA3727725995461C18D9EF006A44F587270058120CD4DE65B47966095AFEFDFBF6CFDAF5D8430FFDA35958A45E277245D255B2984A8076771E7AF81C6C5319BA9DDAFFEB98AC5CE56BDDB6003573CEDCAB8DD5573B4E173DB67E7BDEFE543656022C';
wwv_flow_imp.g_varchar2_table(16) := '4176857D3372AE31F72E712DEFDAF5EC5704586137F3A25CB5550446082802ACC7C291553BEFE073780AFF6788425BBF015EE6FE3613D95A562B022C83BDAE764780BB3E4556D0D69FD0487F58ED92C85CE684690F5DB596459500A13BE6B88E379F6478';
wwv_flow_imp.g_varchar2_table(17) := 'DF0CC7C9C05A47359ED3B435BAED296633D3ED3E560224DC44AE356FDC7EAD21C34B867BFC5F1E6B9E7CDFFF341FFAC053CDA73EF9D1AED0A68F316D0E6B91A1FBE2B7C5B2F892734874D361F7F19A9B803ACB1701B2F7F05A43A07FE8FF9F6AAEBFEF3D';
wwv_flow_imp.g_varchar2_table(18) := 'CDE3EF7CEC4A246DFA18830857036D0319C86A9BF56F02043212E0A2B948E040A922C9DE621B999D6C4FA04B9FAD8608DDDCF6A490399040DAB50E43C0167B6302D84F8B30CD57AB1E44FAB4DAE6CA95A2D51BC36BCB936DC6F7354AAFE10AC5FB085F19';
wwv_flow_imp.g_varchar2_table(19) := '75FE19015B588F09705E5368CBE64A39E6EA8CFD647BDF77C9FC43EB59C39549FA2181B46B1D0F813101564EB02BAB5F8CEC30FB73A509150A09B83EC9FAFE7B81AD23255EAD5B8F09B0AE3D1ED7A4950D75504FF69769B7FF74A7B9F5F22BCD8D1FDFBC';
wwv_flow_imp.g_varchar2_table(20) := '2ADF7EF1FB0D45FA6EB5E352649DAEF5C9D2EC0A29ED65DE763402D47C74B971FA7F74D243707741FE939BCD4B2FFFBAB9FDFA1B6DB9D315C629B75FBF7C665C0A6B6EB58460BC96690496C45E3402947F339F0631D6A8BEABBFD405FC9D816877A486EB';
wwv_flow_imp.g_varchar2_table(21) := 'B5EC81D0433FBA233A86291A01C6A2A77A9670764A6EF898FE2FC2FDBBB6BB4CEEFF36CFAEBFF7DD0DE50B9F7DAEA17CF32B5F6C74A1EFD98F7DB8A130CFA6151DB6B1A97E4D9ED43F6B30654769632B116009671342788ADEFE5DDB4D1F81C93AED1981';
wwv_flow_imp.g_varchar2_table(22) := '4C6013E8D494EBEFFDEF8E0843A9D75B823CFBF196006D611E6B20C3701E3AD035EC9F7B66DDDC9C35C74FD0673761250264F7735661F7535BA7E8255B5E06D9FCB6705AF019BD0E30829920A6D0EE2B3F29E9771A9F20848908F7DEBADBA013DDC68583';
wwv_flow_imp.g_varchar2_table(23) := '4EE6EA2EDB0FDBE839B9DBEEA8C4B5AC12E084273FB5D591E0F44C40DF7BF38DD393B9BAF7E6DD867FF185303283AC6D0E7C99E15F9B88804E7463C39444829FB93247FB287D47AE2B01D4EE931975805C92E0F25729AA695D93C063BC7B38BD10F804EB';
wwv_flow_imp.g_varchar2_table(24) := 'E9317A856C7468C1D8603B094CC18F8F7AFDD1DB950083082040E64840C01178B2946B0E57156AE94B55A363A88B93009BB4CE1AFC1A0D7B3B1A01E66FCB76237C4752EB9A23C130F88759D9D79F90F9E8840CB256DB341FFCA91114ABCAAFA31120E79B';
wwv_flow_imp.g_varchar2_table(25) := '981CBA6C24E0EAA3EFD404E25ADBAC756313814FA12D36719AE18B3C5FD63910BCD414FB35B63C2B016A8E68BA5F49480009E864598A3CEB0094BEDCB5B681C0A7880DD83E0E7E19AD35085809507304F08C4970D9DBA87FB05A3755700DE29327B14BEA';
wwv_flow_imp.g_varchar2_table(26) := '1AFC82C4746D25C0F4B2038CAA0C4016D5FF528CF77C22435DC27F4AC3168870694FD3602B36CB73ADED085CB30F1538A28232B9753AB1B77AF5D5C2947193DB33A3A0449B664C2E62785B04D04199113E7DEF472D1997BAA4C20940C126C83AFC5894FE';
wwv_flow_imp.g_varchar2_table(27) := '6315B760D91001CAD8BE9233EDF5F7BCFB0AA42169AF060ED3688F6D075F2B011C40D2C174EB95DF38AC5867CA0BDFFBE195624E81AB87DAB022B04102B81D6D568FD5808B243EF7574B9A5BBFFA4D57745F09ED17BE7B0E7EB1A75E8304097BBD4102B8';
wwv_flow_imp.g_varchar2_table(28) := '1D6D7697CF23A19274A63D4B5BB765B2A99E02F37BB24102CC3B957A06A78029E3A6D66B936FB365F8E399B6F547EEAF0498D97D1D444FBFFF7FAF66937121C25547CAC6846C6CC01699F2C4BFBF4B9AB57640A012C0012499F2CCFBFFAFD101F6E5E7BF';
wwv_flow_imp.g_varchar2_table(29) := '39F97EC0E53D86C80EADB141D642D0A75B1BE539779DC3DFD83E5502CC203ABC473FFBC98FF456E8ECDB1B681F42DF63B44B9DFEEAE0674147D0FF389F0043DB9993B2A4F63785ED9108B02DEEF3C90EBF7EDCA598407FF613671270051906A2694DEC3E';
wwv_flow_imp.g_varchar2_table(30) := '74A25BE46A9BA48FDAC547E68009F38F562211603BDC67A3F5E7FA211BFE449B6575C01188CF7DFE8BE6EB5064684CBAB0059B427C9135600236F27C943A1201B603171B6DB5D6E32023E0083C2D8BAC3CFA44C643A696656A231B1D7A0C1BB045F785B6';
wwv_flow_imp.g_varchar2_table(31) := '27B10915BA705DEAE587238006F45D4FFC57D32BFF39786EC7F5FC619BC02300753FEF09380D0856DDBFA44DD627F0912D7278338E6E6C903E53DDF3AFF5C7F46C5A7794BEC20810315D66DA4102F0B39FF974F3B4FA8814D5046B38112E7190C027F869';
wwv_flow_imp.g_varchar2_table(32) := '2397D2057FFB661CDD3C2F2B97BA96C9D8EEEAC20810F9C2DCED4B9E0D7EA6FDF8714802D40B1108624E058A0E66E650E8A330EFCBCF7FA379AE7D4F419B3EC6295DE0B76FC0879F4431165E52601E6E4DEE9585112085FBF936F8999604A6D300AF0864';
wwv_flow_imp.g_varchar2_table(33) := 'C84021B09F6B035C17FA28CCA3B0468A0EFC38595F24D7DA4A803C79739F1BF0CC8908B1BC23E3D7C08F85665F8E9500F9F266DFA0F3D3BE5A1FFCC0530DDF1720457FF1056D0A637C2B0C655FDEA7F46659AAB612C0D7E46566F86ADBDEFC7F7DE7630D';
wwv_flow_imp.g_varchar2_table(34) := 'DF1623856F84E4CBF028B4298C75DF0AD3CEDD9E876B59BC2C554723C03233D6022FA5DE8A484A7463C98E46805806ED474E3D13C3F632276E174D2402E434BAD9C79F0A99651F739E9C0F621120A7D116DCB6D63D0559E1BEEC89BB914E80F2766C4F9B';
wwv_flow_imp.g_varchar2_table(35) := '141FDD65E8CC737799FCF8FEDA259643807954ED5E18464CE2F4FF76E457071A961DA4AB8F0EBF494E1C8FF383F47DF922BBC4BA00029CB2C5A9B28134336C5B76D5CFC6DAFFB7E352E9576A36D8B868F497E68DBE6BA0D0588EB563D7D6DF313784DD66';
wwv_flow_imp.g_varchar2_table(36) := '99BD21F3B3B1324AC6EBFFEECC25D245AAA58EB55316F1CBBB1F74BF051B4C4416588159F79CCCFE658263ED580104E8604EF6C2460E33FF638FFF5B327D23C1B1766A24386EC7F04A08666017578B0E7A333071F5CD4BDB2D01B8F2F065116CA4C04096';
wwv_flow_imp.g_varchar2_table(37) := 'FBE7C7CF3F332BFDB56E1ABE24106CC048F0003B30044BE9A3D661CCB37B2923E8B5BDBB2400998B635CFF5038198ECCCF466B006AFB8C00D8801158492F1882E59FDF3C7F596079612CD6FAD7BB2300C14FE6D250B0A1FD3BBF1EADED2102600566BAFF';
wwv_flow_imp.g_varchar2_table(38) := '2F6FDD6DC056F7EDA19D9C00E1C7A51FBC1CD31CD73AF839CE39D6D9507769B92C76B7C86566ECAC0C66600786A21F6CC118ACA56FEB757202C4DE1813E064268E698E6B192783719C73AC4B9F5B9DC362374B7C66C5A16D5F0AD88121588A2D600CD660';
wwv_flow_imp.g_varchar2_table(39) := '2E7D5BAE9313C01D9CB0996C049949AF66C3C860BAAFB65D1030931F2CC1544B0073B0D77DBEED3EDD7C5787CEEF6BDD3E01DABBA940C171CDB1CD8649DFD21A994B65EC613D9882ADC603122CF1CD4CB725125DD6F6B56E9E009299A839AE39B65D6008';
wwv_flow_imp.g_varchar2_table(40) := '99F3EAEF5F6B9A7E02694AFBD3D978324A07EBA96B5105B6600CD608929AF656CBF609F0C8A3DDEFF6214365D9847E02C9A2D247C9AB7FF8A3CFF4A0B960CDEF17A20E1250D0A2AC04084A9E2B051C9F74F089076FFA64BF7EF6F35F48D35AAF64AED11E';
wwv_flow_imp.g_varchar2_table(41) := '6C5F7A4F370A8ED99905B07EE4E9A7E504F070C063EA19626DEDB937698BA0E1930E02C8575190B9BE4A26E6FF8E6B9A1AE79ECE2FBF85D0AADBA999C5972C4AFA91A79F9613208B0333FBA53D1A4DF53390E027684662DA8E57FFF05AA3EFD86DD7F9AF';
wwv_flow_imp.g_varchar2_table(42) := '9F9AF3BAC82D6C348984D0F8661AB3F54DC26A5BB4B1FEE50428C1E1C9E073DB463224571E445D62DC0000070A494441541DFCBC891C7EF26175D74D8D75798C819FAA2B1A6F50295A2EBEF99240AF0F6B4F6E4E9848D3AA40FCF741001320AE7D2D7004';
wwv_flow_imp.g_varchar2_table(43) := '0519525F79081E3EF1E0930FDA22CEE57D80CCCD5D0FAF3FBC49E5CD2A44165B2041E8954864F8D52DC07E0BC26607F2ECF0042020281A75029EE0913E48206DAE18D66B904C5AA126FB639BA8D6F643647C92316A080FF1691FB9442340200157C3FEEA';
wwv_flow_imp.g_varchar2_table(44) := 'CAF3E7F3FF72245372E5D1C12306EA002AF114F8D9CF7F29A636DA56E9C4A7613FC45F9B0462DF5A753402643AE89C719A232419B0BBF29C0C2738C8943ADB6B6504903C9369C9B8F29CA59E7068688BB655DB46BFE94AC47B1F3DCFBB7DC2D07B5D010B';
wwv_flow_imp.g_varchar2_table(45) := 'A211A0005F7A264CEDC970C3097E82A327C0F0C0E920DD64DCAC57218B43D8802D6217BE48DB5643743D8F443077124CF0AF29FD5FC79B893FBB2540E7B32168D86836BC1B6F5F086A97E06FA7763F35C535893665B5AB908AC617BEF3034CE90AB6B9FA';
wwv_flow_imp.g_varchar2_table(46) := 'C23C4D02AE435C0B3B41861703948659DBEBB2124061BC3DAFC4E219270800DB9547440C6BD6481F57A1175E3C07A0F4F7EA191B7A735D1F4ED138D44D667715C13C48006968537462E0F908C54A8013C61D0629F6B013BCC20B994ED41200D276AD210C';
wwv_flow_imp.g_varchar2_table(47) := 'A786CC9F254107647C04097E748B1DDA26E973A935A1EFDFFFABCB92B0391D0E614B53AEB212402B4D637BAB2199E0567682BF12C69040070E81F8FCD7BF65FF57E2269EA3DCF93B5DEDBF4A8B8BD8824DF25C642DE015669C0301125A9E50740A9C7518';
wwv_flow_imp.g_varchar2_table(48) := '737A10785A0FF7F1E127327A7C691BD9E8D072B0015B745F6DBB23E04000BDEDEE828F3093C01B5E3DF844860C4DB0C6C280ACCF9507D95A26BAB141F7D5B61F020E04F01378B4D95C3DF86C9D4CAC7D1F06AB1E9B6C1B4E45B23ED72C59C71B57821FDD';
wwv_flow_imp.g_varchar2_table(49) := 'D257EB30042A01C2701BAD22130F49A027DDF8F1CDE6D6CBAF74E5F69FEEE8A1AE4D1FE5C68F6E36CCED3A0D2FE8E0D39E54C16FE09FC18AFD74550244DC4B48603A0D5071FBF53BCD4B2FFFBA2B377E72B3F9F68BDFEF951B6D1F857914D6E842D6EF64';
wwv_flow_imp.g_varchar2_table(50) := '3FF2A8EE8EDE4E7BE12D8F5E6104488B52F44DCD2D501381C00DD5CF5AAE3A043E593F544E39EBCA0B9C30029447E4F5F7D8B0B71081C025800964AE2F0435451BCCB314E6309735AC4D75D5D1FAF7DFB6076C1801768D981DAC49B7679611C84208029B';
wwv_flow_imp.g_varchar2_table(51) := '0097C2B314E6307752571DF444C0909D4E122A014E409C2B3B58E739FB6CE92FCAD89C8781DB563E01021DB36D20570CC6A4A65D469939421219C96903165CC112A9E8894DF610085F4602045A18B8CC0634570CAE1ED4B63941FD8B89BA584090D92C02';
wwv_flow_imp.g_varchar2_table(52) := '0BAE60D43C17571242939100BE5E448EFCD4BBBA317353C311557E426C7B0448A827000F5FC204A8A84B2610282B1A260C9D1E9A09A31E0166E64E2BAAA33B436027D130C3E31E0176B683D59D8AC02C021909306B4B9D501198446026994FAEB50D5602';
wwv_flow_imp.g_varchar2_table(53) := 'D890394C7F8AB04A039EEFA5CCC5B34A80347BB521A9BE61B51DD75C3CDB2D015CD8BF9DADAC96A64260B7047061FF19D44A973316C76AED96007EDBE847173FD94DD3D405C522A008B09D2C589AA5A5D9536CB41568982240A159D06096A16B55684BB3';
wwv_flow_imp.g_varchar2_table(54) := '675530B22BF74D3FFDF98A00D92D7753D8B7D76D4DE8AC1AC9A1C8ADB8CE77D3FAF3572340CEB8EE76A7EF77D7357AC96ED4C882DA911981D508E0128F51B1A8C11D154E5761A5CF5B8D00518149C8A643F226219E51F73D82B0AC0448164C91056B7107';
wwv_flow_imp.g_varchar2_table(55) := '8A8573386900CEBDBB6C2D20803F4A5B09A6ADD8B9CB88CCECD40202D430C9BC572BAABBD8F297C04CE2B680009372EBE0AE107810F117BC97054C420294E568CF9A7A78F5E038CC8361DF8F49808B1C5B9E45490E47F6A3C3B025C72440962D35A49B2C';
wwv_flow_imp.g_varchar2_table(56) := '7A0DBBBC962959FC5DA6A41260197E05AE3644BB8113051ABE8A499500ABC05E959682C0E10890251996B0BB8683A004B34AB3218C0081E096107C81A697B66FF3F69400F6BC95FE33226FA03B013AC527544F95AFF59D08DF4575BE1581C06DB0CADBC4';
wwv_flow_imp.g_varchar2_table(57) := '4064A7DD09D0293E760877101414255976238B92F5407527C07A3616A379E7B160C63932EB238B33DBECD19B8400A539E981479DBA1081B9E5A32432EA989310773C090156F6292E4239A41D19B095B3651202E48819271D5B09AC9583C009CB9D4E8A46';
wwv_flow_imp.g_varchar2_table(58) := '80BA873B8D909DBB158D004526DBCACA9D87EF72F7A21160B9290B2414C9BE05FED4A5D9108848806C368F15D54C3FC6A4F63821B00F0238B96A99544F0F0B306B75BB6533B759F33EAC4680580ECCBB3833A318430C761AC859B2B9060F02BA0C4E1BA4';
wwv_flow_imp.g_varchar2_table(59) := 'B8CD322C1C74AD4680580EEC292046BE8C3A9A453F9B6B10370887E33D6625408A0D8845A412B63EB52FA9E5076118CBA84039590910686310AE591755657E08E84088951503E56425801F4A75F66E11080CD6147824274041BEA6C0AFCADC3802C909A0';
wwv_flow_imp.g_varchar2_table(60) := '4FBB8D63B519F36BD271DFAAE4047037A5CE8C85804E3A950CD3A81E8E00470B084D86E950081B5D6755BC5DFC3B000000FFFFB59AF85400000006494441540300D73C9D7B23A8AA590000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5840474295995374139)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC5D4FC875C7593FF7039340307F9ACF540D88B48664A18B429216B2F02BA5A8D9345B77C14D1AAA0577422A4DB005774263B1DD48776ED34D';
wwv_flow_imp.g_varchar2_table(2) := '544A695C045A1BE8C22E12628A089FA6F14BD32A852642DECEEFDC3BF7CE9D3BE79CF93FCF9CF30BDFBC67CE9C99679EE7F73CCF6F66CEBDEF9B6B03FF23024460B308900036EB7A1A4E04868104C02820021B468004B061E7D3F46D2300EB9308600709';
wwv_flow_imp.g_varchar2_table(3) := '2C448008748B4020019CA7FC55B766537122D03702E799186F4B200130E5E3A1E64822900F815C99184800F90CA024224004DA21A067260168247825021B448004B041A7D36422A011284C00B95E5568757925027D21203D030A1340AE57157D399DDABA';
wwv_flow_imp.g_varchar2_table(4) := '11909E0C6EADD35A5D19D01A07D3A2C204604EC5FAD6117025C3163191840309608B11489B89C00181751180A4BDD501605E88806404AA1340D11C95B4B792EC75EAB659046CC3AB1340FB1C2D4A4136BED3F742D49856904FB680407502F002B56872B4';
wwv_flow_imp.g_varchar2_table(5) := 'A7A01103216A8CBAF0C76611904900BD27475102DB6CACD2F00208C8248002865615D93B8155058B93D542C0350F09C0850ADB88C0461020016CC4D16B3593A7AD34CF9200D2F0E3E8C608F0B495E60012401A7E1CDD11025BDE2D4CB9890430850CDB57';
wwv_flow_imp.g_varchar2_table(6) := '8700770B972E25015C6232B6FCE95FFDDD0D57F9FC97BEFE4516B918B87C86B6D1A9FC7181C00A09C06FA387A0404132FFD997BFF61D5D3EFFE5AF5DA15CBBB6FB8EAB0CBBABE758E462E0F219DAE0535D8EBE3E9039E2E0223336D2B04202B872BA0E4E';
wwv_flow_imp.g_varchar2_table(7) := '3E3A5E2539820205C9AC28E3862ECEC16C5C1502475F1FC81C710072407C6041405993C173B6AC9000F6E622E1E1C8D1A987843F3A7EDF45F84FA5AD700D5BA9570A1925F7061604149310104BAD6C2D3DEFEA0800CE42D283D5E1C8D1A93951746F3072';
wwv_flow_imp.g_varchar2_table(8) := 'CE7090556DA2C37CFD5C6A2133C68EDA25209640085850FA41C94FD35510804E7A3809CE1A1DE7677F782F253C7C1047AC0201450688311001CA1A6CEA9A0074E2174FFA35789A36E44340110176972001947C82F34B5A92D8250130F197DCCAE7551030';
wwv_flow_imp.g_varchar2_table(9) := '88A0FC7C65B69EDD110018972B7E62B8D53A4427AAD9CD704504FA68504EE7324EEB8600F4AA8FAD573990372239EB62925558DF0E00117CE9EB5F4C36A222A45D100057FDE4902A28A0CCCA5450E1B2A24102EA6367C46CF4449920F5995F3C018C402A';
wwv_flow_imp.g_varchar2_table(10) := '507D8CE9A24F45E776814790921997C6D27E50313BC66E907DF53B8B2680114005647D580ACE7816C3673705275D8BE88C595B037A15BB630C3781DFCFC00604E0A7D8089C02B00976D526CD18D0D574E6444108A8181E633968508ECE7EB1D580009615';
wwv_flow_imp.g_varchar2_table(11) := '1B0153C0E580813288407304542C8F315D5111DFA91A10C0BC6A23500AB0F95E7C4A043A4340C5F418DBC2D416450023400A2861180955C7EF282554F96DAAA5627B8C7141D68B22007EC61F1219CB47A91069EC5B09014502F84E4BA5D916A6D90D6208';
wwv_flow_imp.g_varchar2_table(12) := '401A330E6BFE8FDCD1D4BBBB6BBBF42F0BCD58E0FFE84A06018CC9AF98D15F71F64C4280A78724F852072BF86F8C319F2A28C378193B00267F065752441708E8DD978A79094781E604208509BB081E514AAA754C943E9D2863C026E128D09400C6E4574C';
wwv_flow_imp.g_varchar2_table(13) := 'D889EBA8E619027A293B6BE44D00028A0BC6BF3C1D3064B16B6887A60410AA6C8DFECA2935A6E11C446044C0DC05B488BD66042075F5E7BA36C6257F54424025FD7117D022F69A1140257C390D11108F80B90BD0CA2A62D0D5A2D77604B0E6B37F0B2A2F';
wwv_flow_imp.g_varchar2_table(14) := '1A26145E120195EC376CF9312164CBF0B96F4200E3F6DF47BBD27D4AA1AC3C9A4DF5523A66537018729A3B6CF4BF561F09362100F32BBF4D83A7D9E4011307746D953B1D70542B68BCE7751D03BC072774AC4E0036D36D3378B66975429CAE7EA8E2F9E3';
wwv_flow_imp.g_varchar2_table(15) := 'CBC09AC65627806BBB6BBF5FD340CE45047A41202537626DAC4E0057BBAB8B171EB1CA4F8EBB9A7CD2DD03B53274A7F3EA152E145F5572C3724E750250019D81009414CB90B3DBB4C767A25ADF148AB5D666F53DFF427CC51AA7C466C88DB0D9AB1240BE';
wwv_flow_imp.g_varchar2_table(16) := 'B7FF696991363A0C60F626022108D8EFC842C6C6F4AD4A00310A720C11D81202319F06A4E05395005A9C7152C0E96A2CB7355DB9EBA86C63BF55258016679C23D06BAF2870AB9AD83870ABDA5A7232CB6FEAB6EA7B806A0450FB6C53D26794AD105091AA';
wwv_flow_imp.g_varchar2_table(17) := '7EF25F01046AE64A350248FB8C93D15620CE28720508A49A508D00D214E57E330D3F8EEE0981B4C532CCD26A04C01780618E29D29B3C5A045653688EBD6ACD5CA946002648AC37422047743652BD97697BE3D86A04A062AFEADBCD5E02867A12815804CE';
wwv_flow_imp.g_varchar2_table(18) := 'C6A9043BBBF7BCA946009EFAB0DB0A10888CC515589EC704855FF86219B9F5104200CAE43CD8518A000422635180E6DB53A10A012C7FAEC990D95EE8D1E239049673666EB4FFB32A04E0AF8ED593BC6001B2865BEEF6727831970CD904C058C9E5674172';
wwv_flow_imp.g_varchar2_table(19) := 'C8EA829C51FA7F0EBAF50CDEBAFD92429DBAB81028BC03D83ADB6FDD7E57C8496A234117260049CE8ED085F91B01DA614817D875A1E401D0D32567AD0A01D4FC6EF30538293EE6027101A7778330EC84A9B30863AD9CA942008BD696EC20C4F3EFDEFAF1';
wwv_flow_imp.g_varchar2_table(20) := 'F0F6CDFF1C7EFEBF3F2B662D64630E94F7DFFB45B67920AB86FE25E7485907B2012950D0FA094000E848A0FF7FEFBD51939FFFDFCF8A91C0FBEF9F92FEA7B7DE1E30EF3869C20FC8802CADBF394782D88BA1487E3D0730BAE8C086220890008AC07A2EF4';
wwv_flow_imp.g_varchar2_table(21) := 'B6DBEF187EE5F6DB8F8D0870ACD6C7864C953B7FF5EE3349485C24F05963C00DC6428639E4B6DBEE306FB3D4CDE48740DB0EB4ED8B90EDDC5E99263F734F4A02C88DE884BC7BAF7FB838098068ECE44102239127D49A6CC6188C353B40F69D779D938CF9';
wwv_flow_imp.g_varchar2_table(22) := '3CA6EE4AFEE939E236F2A48D69CF08258075BAAC0609207990A8A6CB91C84868B36DAE8EBE1863F6814CC836DB52EBEEE4BF2755ECC5F838DAB810B3CA867802289AA3EB75594B12F08DE01AC98F23903EF343AF13C1ACD7F7B0D3AB5484209E002A2AE9';
wwv_flow_imp.g_varchar2_table(23) := '055A479D5C24805537A70958AD9154A64CACB8E6BDAB8EC434DB2103B2CCB6D43AE6C07B102DA7C41C5A7697D789C5B5842DF10450429B0DC97491406EF391B8482E2D172BEE1CD1E0598DC4AC3187B699D779044800F3F8147D6A276789C94002E62710';
wwv_flow_imp.g_varchar2_table(24) := '73738020CCE7186BDEE7A883644C3925E630E5B33E81C06197410298C0A74633DEDA9BF3D8C9613ECB553757DF39992639CDF50B7D66928C2F3185CE11D2FF900721433AEE6B587B38C26F83000EC616F35C69F9898AFB7E765FEA4B3E89EA171D2EDC75';
wwv_flow_imp.g_varchar2_table(25) := '47DBF3542EADDD060118C49707484B4A69F9D674BC2502B910D80601E4426B457270DC40C11B795C5764DAAA4DC9BDD66C90007243D857BCE10C8E5F16C267FD287827802BDAF0CC65CDB6117321D2AEED72139FA6CB890036E3E5DC10A63940EA68F37D';
wwv_flow_imp.g_varchar2_table(26) := '00116BEBA592B39F08805E2E897333D9F8F20F56799702D73F74AFAB796CC36E0063C79B941FCDE3AAB395AD325E27024871F21AC75676446E0871AE776DEB1F7AF023C3E31F7F64F8CC139F1E1EFFC4FE3AD6551B9E997A80042003B2CCF6A07AF3FCEB';
wwv_flow_imp.g_varchar2_table(27) := 'CC9195F122014C457365474CA911DB6EAFFA58ED91F80F3FF8D1E1FA7D972B3FDAF00C646013812D2B56278ECB8140DEC02401E4F089301978B38FD55BAB8584C66A8F24D76D73571001C6E83E900599FA9ED74A08EC86E172A6BC3B1A12C025C25DB720';
wwv_flow_imp.g_varchar2_table(28) := '51CD151B898C840E350A6330568F83CCA4A38016C4AB3F027973DD392F09C0094BA1C60A0E3535C7B61F896CB685D4311632F4189080AEF3BA0E04480035FD98F7F8E6D4DC4CD2FB1C677DE7A099C687D43B03FD184701EE02341AEBB89200D6E1C7D10A';
wwv_flow_imp.g_varchar2_table(29) := '6CFFC7CAE10756F04375B8F5CEBB6379ED8D37079457BEFBEAA00BEECDA2C7E0EAFBDE007D59F22250431A09A006CA0DE678487DDC87A4D749FECAF754C2ABF2FA1B3F1A506EFD4411C2A1E0DE2CDF7CE95B03CA6B8A2C20C33C066017D0C01C4E590801';
wwv_flow_imp.g_varchar2_table(30) := '124021605B8835BFBDF7BA4A7424BD4EF4187D4C197ABC39876EDBFAB5C2C9AE18C4248062D01A822BBFFC3366BEA83EFC3BBF3D3CF907379C05CF2E06146CF0FD35E5930A32534D907B4F5079D648009E4025759B895BF38F62982FF042E6C38B397C6D';
wwv_flow_imp.g_varchar2_table(31) := 'D7B53D4752FFC5E79E1A50BEF137CF8DD727FF501180A3E83EE8A749C2D60373602EBBDDF73ED6C6BDFC89549B68DE8FE9F3672DADFB2780CE9D6FFEE51D2497FD226F291090FCF86D3E8C35FB9A898F3A8AF97C1866586918064D129A0C54D3F11FE6C2';
wwv_flow_imp.g_varchar2_table(32) := '57844375B5FB9BE477141E539937254662C098A69307E8E9EE2A880022818C1CE686A37E2BFE2C9899085821ED4499D20AFD90FCE673243A567214D4CD67E7757FE60419B888205457F4D73A80F860BBBEEFF7EA8FA3441B0511C01EC826F9BC9FBA997F';
wwv_flow_imp.g_varchar2_table(33) := '900CE6E4481424B7D966D7B10D473FB31D498F329FF8E688B03A88004703731474802E669B5D872DE8A7DB4178FC63A01A8DB6574104B007A2492E36619DBDBDF88995F09EEBF7A37A2C481824CEB1C1A8A01DDB70DD8484C70A8DAB6E2B750509D87341';
wwv_flow_imp.g_varchar2_table(34) := '17E8E49A13EDB0453F43F2E34FA2EB7B5E2F11A8D9228E006A1A2F692E5F12B0130A2B3256FDDAB6604ECCADE7459243377D8F2BEED18E3A0A931F28C82A240041FE5822013BA1908058915B9980B9CD5D07921D3A421F5C718F3A0A931F28C82B240061';
wwv_flow_imp.g_varchar2_table(35) := '3E99230133A1907848C0D6EA6327005DB41ED011EF0470D56D4C7E8DC4F2B5F6699404B0EC93EA3DA648C054048967DEB7AC632762CE8F7702FA9EC9AF91F0BBD67E074602F0F34BF55E1724602C0D76C25557CE9A103B00974E4C7E0B2881B72400814E';
wwv_flow_imp.g_varchar2_table(36) := 'D12A9D91C0616940A249D8FA6B1DF5153A8108F43DAE7CDB0F146417124025FF180B78D08CE6761A039168B84A2C2027532F7C4BD1BCAF5E3F9066CD7963FD1C3B2ED5B6000268A562AA8932C6E788453BC16458A6B5D80DD801A0E816F345A06EAB7A6D';
wwv_flow_imp.g_varchar2_table(37) := '10B2B17EC6B8AAD81C260B2080562A1E34DDE8A5791279E3BE8F0F93A4ECDD8BB72876AC8640000154D389131D10C067E9876A3797D7FEFD3FCE746D7E0C38D38637360224001B11C1F7AFBD799E5C12557DF19F5F3E53AB9F1DCC99DA8B370D4E178B3A';
wwv_flow_imp.g_varchar2_table(38) := 'C574904300FB1D648C0DAB1D63270F565714A906BFF84FE7C90F3DD77A0CC81DAEC0AA459143006BA1D4C25EFCEBAF7EA3F00CF1E2EDD53F5ED2D647D64B063904B0759F5BF6CF9D9D259280BDFA3FF0EBA7DF6E9CB3C532BBC96DBD74F335AFDEFE8204';
wwv_flow_imp.g_varchar2_table(39) := 'E0EB93CAFDCCAD3392E9D18FFDEE51031C03EC843B3E6C50812EE6EA6FEADA409DE029EBA55BB06AC50790008A439C6782C73EF67B0388404B43C28108F47DAB2B74802E7A7E243F74D5F7B89A6486FB62A5D34C2E868787601280074839BB603BEC53CC';
wwv_flow_imp.g_varchar2_table(40) := '397FF337F6DBE947150998ED380A2001CDB69A75CC0D1DCC39EDE4C733FC29F1509B312EB82CECE5171E074F173C402041910082BD18370009805F93FDE93B6F0FF83B7E4BC5FE0400B33EA088E0C93FFA14AAC78204C416FCD89058F14D1257F29BBA69';
wwv_flow_imp.g_varchar2_table(41) := 'D2823AD8012CD98BE7F843A328C00AE37297E6F9E70B6E6EC367E4910066C0C9F908018E441812A31024F0A8F13E003A620B9E8B047CD4C35C201ECCAD0B74826EFA3EE50AAC52C673AC3F0224007FACA27BE65ED1B0CD46C2990AE5240153AE59D7AB3E';
wwv_flow_imp.g_varchar2_table(42) := 'E632DBA10B7432DB52EBB9314BD5A7D4F8D6724900153C30AEFC8779F03BF2F73FF05BC3527AD310BD00000F8249444154B1FF52F061F8F1828443E21D1B540589F9D49F3F37608556B759FF4126567D90802918DBFEC7AC7713E673D461CB92BD780E6C';
wwv_flow_imp.g_varchar2_table(43) := 'D01FC5C40CF72C6510200194C1B58A5424DEE7FEE48F875244806447D23F0552B1BEE28B4F243077AE6D7F15C0844FD2E2150109407850F8A8F7985A816D12C038BD23401263054741FB5441C2A3A0BF2EB8B7FB63AE279FF894DDCCFB44047CDEBF244E';
wwv_flow_imp.g_varchar2_table(44) := '71319C047001496C430BFE3EE90A12C08A8CE43CB5EE6B48629001CA536A35D74527B97D8FFE28FBD1A79F908D391E5384736AAD506B911915CC92300509209B176444299213498A2DFA9269487294A57ECD125F2BD6965BB516ABBC920056E9D661303F';
wwv_flow_imp.g_varchar2_table(45) := '87BFFEA17B87871EFC88B7A5E88FE23D801DE521E0499AD7E4694E8D722370DF7DF70E0F3FF8D1E1334F7C7A2C8F7FFC910105A480AB59D0E7F14F3C32604C6E3D28AF22029E1B521240459F4899EABA2204149002AE6691A2E3DAF590621F09408A27A8';
wwv_flow_imp.g_varchar2_table(46) := '07116880404704E079A8690022A72402BD22D01101781E6A223D417A89048EC3BA46A02302288B73597A29ABBB5CE9A455976F24B591002A7BE3B6DBEEA83C63CBE9B649AB3DD19E4002E8093EBFE472FD6EBFDFC86DF5C22F0D698BF1474474BDB76B4F';
wwv_flow_imp.g_varchar2_table(47) := 'B45791007C13BB1FF8E62CD2CFECFFB987F91B6FBD05764D7DF1DB80367635E7DFCA5C1509A09FC4F675FE9C45EFBDF78B017F01C85CFDB1C2E1FFF8EB2B7F6BFD800D30D276033B60A8EFD770956643450290667A397DF0C72CF0576DB08AE95910D877';
wwv_flow_imp.g_varchar2_table(48) := 'DE75B7BEE57502016064EE928021FE4C58FEDD80DEA34D28B2916612406647235091FCA658043402DB6CCB5F9FDB8FE49FADA4C47BAF7F7800619A736037006CCDB6B4FA7AF04AC1810490829E3116AB3EB6AB0854A3790C6404B4D956A6BEAE150D84E9';
wwv_flow_imp.g_varchar2_table(49) := '2201607CC24F86CD32B438A1325973284A029844CBFF01921FAB3EB6AB7A1456FD7BAEDF3F2090751BAF6108003B60688E02C6A723818C55DC570BD38E267587A22480444F605B8AE437C520F9B1EAE3A596D9CE7A3802C0107F2FD0B51B00F6E11239C2';
wwv_flow_imp.g_varchar2_table(50) := '44800460A21150C7AA8FED68BB2D7F80B2935D1D4BC264DFB60FB01B7091007C10A799633F1C27A8EB51248008F721F9B1EA633BAA8763D5C7761581AADB725DFFEBBFDFCE23EA22E62F1AF2CC1323C5838B802D3036C5C307A72381F964A9EE31E19288';
wwv_flow_imp.g_varchar2_table(51) := '153CCF40006582A88CD4408F4DC40892DF9484E4EF62CB3FDA33FE30D52F520F262D4F87CF1D098A189249A854311908A04C4095911AE8068FA0C4B614C97F21598401175AA9060FA3542FE9FFB01B00F6D2F594AE5F0602906E627EFDB00D45F08DD7A9';
wwv_flow_imp.g_varchar2_table(52) := '2FF724E6197615C390286490F1DFDE96FCBA8004F40B42F822FF0CEB97480288F031B6A1083E5C23867B0DD9BF5CDC6F236EBE95E91D80D7CC793A993AE39C9E47AA21650FCDD850DA17E3242BFD4102C8E6D83CAB355E30E2CDB69D343773BD0834EC35';
wwv_flow_imp.g_varchar2_table(53) := '72C8684DAFDABA82CCB27F649707EE74633D2448EE4202C8E69DF4744292E005A39DFC50F1E65B3FC6256B2995432E5D4102716FEBB39A4C61160224000B9056B758F5912453F307BF559F1254A1DDD4D53EFFC346105D05353885070224000F904A7699';
wwv_flow_imp.g_varchar2_table(54) := 'DAF2E3A5168A9E1B676A7B6BAD9F49BA4247E8AA75C2CB52147D8F6B3F24506A8F041464141240433F6025B4B7FC583191F878C188827BADE2F77FF06FBA2AF66A6FFF61035ED2B94840FE9120FD5827D65107C5480007206A5F5C5B7E2409BE5380A4D1';
wwv_flow_imp.g_varchar2_table(55) := 'FAA04DD7B1B26285D5F712AFDFFFC10F8F6A99BA8304F44776C70EAAD2CF6E4029BBC27F2480CA4E9DDBF223496C754C32C033C9BB807FB576282E7BD06612036C220900858265E6244302F0C47D06434F09C380E49FDBF24F09321346EA2E003B93A9D5';
wwv_flow_imp.g_varchar2_table(56) := 'DFB66B8A04B02BB2FBF23E0302332719128089EF2450BB61F291397EA18EE437BB20B1ED2DBFF95CD79130D2DF05BCF88FDF3EFBDE2274D6FABBAE786E1F09F0F1672F24E0B320B8EC96D64602303D32E9D5F4F4C70B3F732ABCE84312986D737590857E';
wwv_flow_imp.g_varchar2_table(57) := '8E5DC08B2F7D5BDF56BCBA71D05B7FFDD4D47549396060F6070960A7B434AEF5736D6B6B3D52E72701A422E8391EE75CDD15016F9FEDF5B3A92BFA639C7E0E12D089A7DBCA5F2F19123AD85B7F2475882EE86FDA6662152267B9EFA5FECB63D6DD830450';
wwv_flow_imp.g_varchar2_table(58) := 'C1BFF68A86808F9916E3CE8F023F1C908031B2728CC1DC66F24337E818231B63F538EC02743DEF752DEB763E544800F9B09C946406B419E89303661EE09D8129030988449C1952E411E6C4DCA670E866DE87D4B1C331FBDBA4693EEBA1DE8B8E24805E3C';
wwv_flow_imp.g_varchar2_table(59) := '65E8696E97D18C44ACF54E006FFB3117E6C4DC2820A47B7EED7E54375B7A3D5C90003A0C59AC9678838EC4D3EADF7CEB7F86AFFEFD3F143D1260D5C7DBFE9BC6AF274307ACFCEEFFE969AF69A151F5BFF67AB82001F8FB585C4F24DE6937B00F41ACCC20';
wwv_flow_imp.g_varchar2_table(60) := '02F317725215872C7BD5874C9DFCA8BBCB5E27F733B64A40800420C10B093AE0A5DB89044E82CC55FA9D77DE3D3D88A841168A3914738280CCB612F51EF710257028259304500AD98A724102381220295DD3DEFAC9BBC3375FFAD6F0CA775F1D5E7BE3CD';
wwv_flow_imp.g_varchar2_table(61) := 'B1DC52A460173C431FF47DFD8D1FB9440D58F543BFC3E014E4D9C83D84275091DD480091C0491C06220009A0B8F4031120B1515EF9DEAB835DD08E3EAEB13AF1B1EAE31D84AB0FDBA421B0BC7F220148F359AC3E87A5722481BBEE1EF48E00891B2B1263';
wwv_flow_imp.g_varchar2_table(62) := '412658F1EB24FE72C0C6DAB2CD7187A098319E0430034E578F1CB9033240E26A32403223A9516CDBD0A60B121E63301632EAADF8CB016BEB2DEDBE377D4800BD792C525F24320A921A05096E16B4E9522FE1238DE1B06C089000B241392D082BEBF4533E';
wwv_flow_imp.g_varchar2_table(63) := '91828063132545B5627A90008A417B126CAEA8EE2FCC9CFA6EB986230AECC7D5C40C6D35CA160F2024801A91A5E6C0761B676B6CC3D5ED36FE056614B0E919A31E9D5A85003EB8FAE05F7A0427B7CE2D56B5BD0D8D36B711D3B6C3688F94949FB5722623';
wwv_flow_imp.g_varchar2_table(64) := '0144785B0ADAABD72370295E3D1E345023704900D179CC20D3A0B6B846BBAD85B29C530C029704C03C16E39C1045E8B610B4F2F7F59698DD5169D47F4900DE96B0E3BA10480BA4756151D09AEC30A7310A09A0A0AFF38ACE1E39967A698164096B7BBB22';
wwv_flow_imp.g_varchar2_table(65) := '534A03598500FEF62F9F79B9B421B3F2571110AB3062D64DD91E96E6CA6C8A4E0BAA9533550860DACC8C4FE6F2A3D380E854ED8C4EED4354CF5A562300959F6577012BCC168559CFB145DD3B40A01A01748005552402221050C45F76B134AC24011860B0';
wwv_flow_imp.g_varchar2_table(66) := 'BA6504B0854411808162805A5A542380DDD5AE1AABD5028FF3AC0901641D4A984D257AEF865DB55CA94600B5BEDB5CC221B33265C4CCAC8A4B0F774B1DF87CB508542380D522B882EC590187AD2ABC6A2E96D508A0D6E79AAB8A8462C6AC80B516B1E9D7';
wwv_flow_imp.g_varchar2_table(67) := 'C69AB9528D00E02FB5D2543BDB60BEA4A2944D1A2F7A708A71BD24568A8D7ECE2BD14B695D35470A13402FC1E27065C7AA3BACC9D8A44234A3348A3A47A0F6CBF2C204701E2C571F5C3D7F6E2EEF88001168894061023837ADE6D9E67C66DE11813E10F8';
wwv_flow_imp.g_varchar2_table(68) := 'CA179EAEBA48461140CAEE58ED09A2CF3829F3F6E17E6AD90B0225F44CC98D587DA20840291A3BDF9072C64999375A610E2402951048C98D5815A3082076328CABF91927E6632102BD20D02237AA1300DE03A8953CFA18D08B33A927115844402582D907';
wwv_flow_imp.g_varchar2_table(69) := 'B961DED7A857270018C54F0380028B8D40CE773C3965D97A66BB3795BCDA3D974D6E80A02604D082E9023061D74608580B62921639652529E239B8F6DB7FAD561302C0E4CA411B3806EC602A0B119847A0D1EA0FA5A2082047586FE318A0680E281B2507';
wwv_flow_imp.g_varchar2_table(70) := '768638568940120251047019D6E13AE018A0E46C6017708E8DB2F9BC81775D21905D59B5FAB7DAFEC3962802C0C01C651BBB801C48510611C88380BD036D4A005BDD05E471E59AA4D86129CBB662DA3558FDED1D685302809B45EE026C94A0284B410464';
wwv_flow_imp.g_varchar2_table(71) := '035E4ABB965B7FEDCCE604805DC0A098502B24E25A8CF2455847252211C83A4C48CC372700800A26542C2BF785A0520E7AAEBFAC93F9F2599549924A7EC4BC84781241000042E451008AA164F23B44C92EEB64BA7C56E5912425F9118B620840E4510008';
wwv_flow_imp.g_varchar2_table(72) := 'B110819C08A8D53FA7B85459620800868CCC280C20E8C54204B220A0627B8CF12CC2F208492780CCDBE3112005541EF34A4BC96C7C697529BF1D022AA6C7D87668D0328AD20920CFB1E80C96112805D859A3C89B02C68BB43346A996611DA36FC1312A96';
wwv_flow_imp.g_varchar2_table(73) := 'C7989E98A26514A513C08451A9CD23600AB854391CDF0A819661DDCA66C7BC2A86C758763C92D024960000CE089C0210751622D00A81E87955EC8E311C2D20C3C0858D98680280F923800A48D459DA21B01047ED140B99B9E6A644C5EC18BB21FA95E8BB';
wwv_flow_imp.g_varchar2_table(74) := '60B37802002600F22BCF7E7627EE1B83506E2365218EE651481A3C2F3AE869051653A6BEFCC107579F44CC06E9D6A8731704A0B1194155CCAAEF79ED04810A89270209159B2F3CFBD94F8EDF6911A1D0B2125D1100CC01097037002458F22030CF4E3E73';
wwv_flow_imp.g_varchar2_table(75) := 'F4B6EA9B367547005A7910C1782450ACABDB782502E108A8F40D1F348E5023C7EDFED9AA9FCE27A3EC5A3FBA2500000412402111008D35943EB2C799F81A7EF550577BB80612804C078104C6C217853DC4DC8C8E72B3476936AEF6387E9EADF833D6F4F0';
wwv_flow_imp.g_varchar2_table(76) := '289000140CC2ADDA13C1333BBC89C5CE40692CF7D78C856319AB9ECC6522DC9A3176D41113B1B4A6A4379108240073A8E4FAD58037B12003380EAC0D3240199D5A40F5B5047D0E6814C639C444CA88F784D2FB6514243C62668C9D2F3CFD3C62295219F1';
wwv_flow_imp.g_varchar2_table(77) := 'C3BA24801817830C5046A7AAA3029C0C424081D35152BCA5C6A70C8F1A1B8343D4440D0785DB38EF09F5744C725CE17BC4018A4EF8179E7DA6DAC778E1B6E577441902286C99725E321260751002CA0BEAB35B1404812E080A5741D04829576A7B2A4597';
wwv_flow_imp.g_varchar2_table(78) := '527A84DAE8F219DAB45FE1675DE07BC401CA29A07244D749DA5CADDE4CD35A94210009964DDBECF50441E12A081A96A79F978A81CB6768F372BAD1C9592DBCB039E72CDC5886000A2B4DF144A009022B58D86CDC48003622BC27021B42800420D1D92BDC';
wwv_flow_imp.g_varchar2_table(79) := '6A4A84993A0D0309406214AC70AB2911E6299DB6D4BE2202D86DC96FB495086441604504C065334B4450C8A610581101E4F41B771339D15C93ACB5450609C0199DDC4D3861496E949F3E4B26AE2D3248004B1EE7F38C08AC2D7D3242D3481409A011F09C';
wwv_flow_imp.g_varchar2_table(80) := 'B62F04FADFBBB8F12601B871612B11384360AD7B1712C0999B79B36504B6683B09608B5EA7CD44E0800009E000042F44608B0864260089AF4A24EAB4C550A3CD1211C84C00125F9548D44962286C5BA7AD5AEF4F005C48B71A23B47BC508F8130017D2AE';
wwv_flow_imp.g_varchar2_table(81) := 'C2807C3D0CC46058FCCF9F001645B1832404C8D7C3400C9623329C0048ABCBA8B2C701813E82E5A0EC262F6E0298F31B697593811267745CB0CC855F9C1E1C3585809B00E2FC363507DB894010020CBF20B8923ABB09204924074B4680ABAB64EFD4D76D';
wwv_flow_imp.g_varchar2_table(82) := 'C304B0CD54E0EA7A9E645BBFFB25000000FFFF3A00031E000000064944415403007A2A12C514C0AE4C0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5840474574120374140)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000004D249444154780184563D885C5514FEEE8BB3B321922C645DE26A1188C620220A8228288A08E98CA54D2A2BC1584B5A05C5DA1041B0B4D54E4823986E0515D446';
wwv_flow_imp.g_varchar2_table(2) := 'B0108C1A6336862CD9DD81DC7CDF39E7DE77DFCC9BE472CE3D7FDFF979F7FDCC74E73EBC98DF234B3A7F965D5ECCE73E081EC4E95B6A37B94B314D3EEB77E0CA64A744214B92AA84986A2585AB114AF5558581F944BA2A294626D900F253A76001520237';
wwv_flow_imp.g_varchar2_table(3) := '5AEEA3D2D282930E520B71DD6B00112C26B464904975801CC0447C0E8C49EA49B162D0764A2E62D830960AD55D08B244D7E7CF756832B24004A706524E69A1A886A53351264A2897B249A5D553475C6F51EB81D4487405B1A557343B0F62E6F25E0C0896';
wwv_flow_imp.g_varchar2_table(4) := '2907101AF207B28AAE6AAD42B09925C3EC3C9CB5C40C088B9543CBE09A8B0B20FFBCBB9B77B4B674B19259320E535AC3AA4A53425CB0741959BE69BEF1605C0960674972856222B27280D479E7E6FF42150F8A2D47D50D813E96FDAE44398FD220516790';
wwv_flow_imp.g_varchar2_table(5) := 'FBF82D60C0C91E3F8067FBE0E123D8DFDBE52C4A4F3814B69A1F3ABC86B2DC3EE2A6A0D4BC159511B2010C67DB22C2DC3C371599EDED11202DDB30933B333C7AEC28F5DBF40779380CCB0E5DC26D4164896D80D62167CB8AF100E8F2641E0175E001363F';
wwv_flow_imp.g_varchar2_table(6) := 'F9F809D30F4E0E98AC1BA1249ACAA6A8147608B93B6DF763E1F9123A8C9575CC6FBFF5065E7AEE29BCFFCE593CFFF413F5BE4F56A786538E29F7D946066087921D921EBB70DDF7ED6BFFE0F5179FC5A9C78E1BABFE99D3AFE0DDB36FDA102BD355B9861C';
wwv_flow_imp.g_varchar2_table(7) := '75AC88222A28491E1980E80208C9478050A753278EE3CCE957DDD04EB80A6BA0FDFD5D7986AC78D441C8148ABEAC1CA098C3BC54CC28A03740477FFDFA363EFAF48B1245D4C257DF7C8B679E3C69A7209C86B2602D84BAE2DD42668C03C8A456C3541851';
wwv_flow_imp.g_varchar2_table(8) := '5F6A280DF406E8166C3EBC81D75E7E01E73FBE80CB5B3FE1F32FBFC6F94F2E10A70731DBEB092D2B59ABC833CA1C40FEEC7DB274B2CE866229B1B806F9F7C62D1C5D5FC7E6B10D3CB2F910E10C70776A75F78CED1C80403626C1A700177DDC0BE94815AF';
wwv_flow_imp.g_varchar2_table(9) := '5E192558A5A21E58994E792BB66B042CACA824E61607609247EDBBE92A7D0252A8F98405F525A429EF80E5135B7244267C13C47A6EC0E68AE5905E1FBE32D0819B5B098641B3E8D267B6BC5A1AE6CADF571B002C45772C53BBF2D7555EB9FF662847ACE6';
wwv_flow_imp.g_varchar2_table(10) := 'B0959BDD54DB3AE69952800E0B9709F7E815D349ECCC803FD9C84265E3A06A7E63670FC2F8952BC88004B9D768885496CE4EFA3833DA0466BBBBD015892F7DF73DD4F0DA7FDB106FFDF0332E5DDEB23760CAE3D71BE3A9EA32AFC9666D92B47B0CD0270B';
wwv_flow_imp.g_varchar2_table(11) := '083B2A65256B343BB08A1F7FFD0DBFFCFE07D6D637E85B8356CDAA0A2C13B6942FA50F7280E2546039EB1BE0B7292325CF916F65E5A09D4CCDCCE030FC397688B9E982CC649F5469E6B68D03286CFAC83604831F2881F4E99274F6FCC416490EDBA438EB';
wwv_flow_imp.g_varchar2_table(12) := '01952694A5DB10F28813DF0226626C2903DC48355CAA85A3ED259838425558D36A516993587FF90908A88A9424662E92C2BD776861C985CDD7E200E350BBD8402F968E00D0B71980141F385056EE33CC65FF8AB3A9DA9428C9C7AD57DDD1ECFD33A0BF29';
wwv_flow_imp.g_varchar2_table(13) := '010CC15325B2AF486348ED334058FC2BF66C951BA231372FB81C4B85C40ADE917A501B0ED74094B852A9DB2DE0F51A262FB41B1B2913CB4CEE8BD4F8050330C43471BDCA19B80B0000FFFF439F2878000000064944415403009F43B6946460F766000000';
wwv_flow_imp.g_varchar2_table(14) := '0049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5840473614003374136)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801EC9D4DA834D979DF5B06CD0C08693CD6307232208C15315A380B833436686308C68E37D636BB215B43C0BB64E74502D96565C82A7897ADBCB1';
wwv_flow_imp.g_varchar2_table(2) := '1D8CC11B811D0BBC481623149B2098C433BCD2E803C1CC7821DFDFBDB7DEB7BA6F77D53955E79C3A1FBF61EA7677D5F9789EDF53759EFF3955DDEFCFFDBBFFF45F7FE62603CF01CF01CF01CF81EACE81FF684C72C6E4E74EFE27010948400212A891C0A7';
wwv_flow_imp.g_varchar2_table(3) := '6A34AA179B4E2705403FB1D413094840028D11F85463F6F665AE02A0AF78EA8D042420818608FCAC215BFB32156F9A16006A4742E82681BD04BC92F612B4BE045A24D0B400503BB678CA69737D0446BF921440F59D935A9497C043EB4D0B800717FC2B01';
wwv_flow_imp.g_varchar2_table(4) := '0948600F81C105D0E0EEEF39735AAFAB00683D82DADF3C01E79FCD87B06D073C01DB8EDF06EBA72A0A808944E157AFB9C2C00B76171B5B2760058363571290C073020A80E728CABE71D02FCBBB646FC6B6246DFB928004E208BC28AD0078C1C277129080';
wwv_flow_imp.g_varchar2_table(5) := '04242081610828008609B58E4A40021290C00381D81B750FB5D2FF2D6FC7DC877D02C0B5CE394BDF4B400212904013046A495EC7DAB14F001C2B5E9A38CDDA35D2E0B61B3B2D97800424708DC0F9BE7D02E0BC2D3F7545E05865DA154A9D918004245021';
wwv_flow_imp.g_varchar2_table(6) := '0105408541D124094840021290406A02B4375FDB550040C44D0212908004AA26304F5C551B5AB971F3B55D0540E5C1D23C0948400212389DE6894B1E5B083CADA30078CAC43D12908004242081EE092800BA0FB10E4A4002471070C9FA08EAF6798BC0B5';
wwv_flow_imp.g_varchar2_table(7) := 'FD0A806B54DC2701094860270197AC7702B47A76020A80EC88ED40021290800424702481EB7D2B00AE7371AF042420010948A06B020A80AEC3AB73129080045E10F0B984172C5EBCEB9FCA0B5FCFDF2900CE79F84902129040B7047C2EE15A68C7A5A200';
wwv_flow_imp.g_varchar2_table(8) := 'B8763EB84F021290800424D00581DB4E28006EB3F188042420010948A05B020A806E43AB631290800424303A8125FF2B1100E33E84B1141C8F494002129080047211A844008CFB1046AEC0DAAE042420815D041C9677E1ABA3F2B215F9058027D172043C';
wwv_flow_imp.g_varchar2_table(9) := '2A010948A046022ECCD61895A436E517009E4449036663129080042420811002F332D752F13601E0AC7ECED5F712908004242081AA095C4BDBDB04C0352951B5EB1AB78BC0B533675783569640DF041C22FB8E6F1BDEAD5BB94D00ACB76B899E08389AF5';
wwv_flow_imp.g_varchar2_table(10) := '144D7D294040CD5C00B25DEC26A000D88DD00624200109484002751108B146011042C93212908004242081CE0828003A0BA8EE4840021290C0E804C2FC570084711AB7943733C78DBD9E4B40025D135000741DDE04CE55FA0060A56625006E1312908004';
wwv_flow_imp.g_varchar2_table(11) := 'F61108ADAD00082565B9AA08B8305155383446021268908002A0C1A069B2042420010948E03A81F0BD0A807056969480042420010974434001D04D2875241901EF2F24436943129040590231BD2900626859760C023E6138469CF55202831350000C7E02';
wwv_flow_imp.g_varchar2_table(12) := 'E8BE0424200109F44220CE0F05401C2F4B4B203D016F39A4676A8B1290C02A0105C02A220B482033818CB71C32369D198ACD4BE00501CFE3172C96DEC51E5300C412B3BC041A22E0E2C2142C53C844A2C557CFE33C515300E4E16AAB12904055044C2155';
wwv_flow_imp.g_varchar2_table(13) := '8543633210886F520110CFCC1A12908004242081E60928009A0FA10E4840021290C0E804B6F8AF00D842CD3A129080042420812608DC7EFE4501D044003552021290800424708BC0D2FEDBCFBF280096B8794C021290800424D029010540A781ADC2ADDB';
wwv_flow_imp.g_varchar2_table(14) := 'C2B30AF33442021290400F04B6FAA00098933361CD69EC7F7FFBD6D3FEB66D41021290800476115000CCF199B0E6347C2F0109484002D513D86EA002603B3B6B4A4002129080049A25A0006836741A2E0109484002A313D8E37F0702C075FB3D27807525';
wwv_flow_imp.g_varchar2_table(15) := '20010948604C021D08009FDC1BF3D4D56B09484002A313D8E77F0702601F006B4B4002129080044624A0001831EAFA2C0109484002CD13D8EB403901E04AFDDE58595F021290800424908C403901E0B37AC9826643120822A0E80EC2642109B44960BFD5';
wwv_flow_imp.g_varchar2_table(16) := 'E504C07E5B6D41021288215052742B366222635909544140015045183442028D132829361A47A5F912484120451B0A800414FB1BFBFAF32841986D0202CEF4A1E0268134040EBE9E140009C278700C137870D9447F1E5D7AE8E78D04D4861BC1594D0257';
wwv_flow_imp.g_varchar2_table(17) := '086CBE9EAEB4B5619702600334AB484002129080045A27A000683D82DA2F0109484002431148E5AC02201549DB9180042420010934444001D050B034550212908004462790CE7F05403A96D95A3AF839916C7ED9B004242001091C474001701CFBE09E7D';
wwv_flow_imp.g_varchar2_table(18) := '263F18950525200109744D20A5730A8094346D4B021290800424D0080105402381D24C0948400212189D405AFF15006979DA9A0424208105023ED1B300C743850928000A03B73B09486064023ED13372F4F7FA9EBABE02203551DB938004242001093440';
wwv_flow_imp.g_varchar2_table(19) := '4001D0409034510212A88F808BF9F5C5A46F8BD27BA7005861EA45BE02C8C3121894808BF98306BE23B715002BC1F4225F01E4610948400212C84E2047070A801C546D530212908004245039010540E501D23C0948400212189D401EFF150079B8DAAA04';
wwv_flow_imp.g_varchar2_table(20) := '242081CE08F8445467013D29007A8BA8FE48400212C842C027A2B2600D6834571105402EB2B62B010948400212A8988002A0E2E0689A04245096808BDC6579DB5B08817C651400F9D8DAB20424D0180117B91B0B98E6EE22A000D885CFCA129080042420';
wwv_flow_imp.g_varchar2_table(21) := '817C0472B6AC00C849D7B62520010948A01102E3DD008A1400E3016AE4CCD54C0948400212D845A0C61B40BB1C5AAD1C2900C603B44AD002129080042420810609440A80063DD464094840021290408304729BAC00C84D786ABFBAC5136FE74CA1F15502';
wwv_flow_imp.g_varchar2_table(22) := '1290C088041400A5A25E5DBEAD4E91948A84FD4840029B095437906DF6A4FE8AF92D5400E4676C0F129080043A21E0C4A1CD405E176E0A8036A3A9D51290800424D03181B4AE5D176E0A80B494BB6BEDBA6EECCE4D1D92800424301C0105C070218F73F8';
wwv_flow_imp.g_varchar2_table(23) := 'BA6E8C6BC3D212908004241043A04C59054019CEC7F662163F96BFBD4B400212A8908002A0C2A02437C975FCE4486D50021290402E02A5DA550094226D3F12A89080DAB0C2A06892040A11500014026D3712A8918077876A8C8A368D4DA09CF70A8072AC';
wwv_flow_imp.g_varchar2_table(24) := 'ED49021290C078045499D5C65C01506D68344C021290400704BCCF1415C492850B0800A35F32A0F6250109484002120821504000B8FE131208CB4840021290C0E804CAFA5F40009475C8DE2420813108B8B638469CF5321F0105403EB6B62C01096424E0';
wwv_flow_imp.g_varchar2_table(25) := 'DA6246B8367D0881D29D2A004A13B73F0948400212A888C0B86B490A808A4E434D918004242081D2046A594B2AEDF7E9A40028CFDC1E2520814B02E38EC19724FC2C8162041400C550DB9104247093C0A76E1EF1800486207084930A8023A8DBA7042420';
wwv_flow_imp.g_varchar2_table(26) := '010948E060020A80830360F712B84EC029F1752EEE95408F048EF14901700C777B95C00A016F8AAF00F2B00424B0938002602740AB4B400212908004F61038AAAE02E028F2F62B01094840021238908002E040F8762D0109484002A31338CE7F05C071EC';
wwv_flow_imp.g_varchar2_table(27) := 'ED5902129080042470180105C061E8ED580212908004462770A4FF0A8023E9DBB7042420010948E020020A8083C0DBAD04242001098C4EE058FF1500C7F2B7F75502FE20CE2A220B48400212D8404001B0019A554A12F007714AD2B62F0948A01C81A37B';
wwv_flow_imp.g_varchar2_table(28) := '52001C1D01FBBF27F0D31FFFE8F4E1B3F7EF37DEDFEFECE04FE8FAC5271F7F74EF3B0C7AF27F0A61EFFE4D7E5E7B259EC4F583F7BE77E2FDB532EE93C01104A20440E860768423F6D92E0106C79FFEE447A77FFCF8E3FB8DF70C96248D76BD7AB03C64FD';
wwv_flow_imp.g_varchar2_table(29) := '02FF7FF8EC837BDF6180FFEC7B68A1FDBFF872E95F2FF15D8B0EBE134FE24A59DE8FE23BFE1EBFD59CB58EA71325004206B3E35DD282960830239A06C74BBB491A3D88804BBFE69F6FF90F1392C7BC6CD6F7992E6E7CC0976BB6930CAFEDEF65DFC8BED7';
wwv_flow_imp.g_varchar2_table(30) := '13C34C27763D0EEEB2244A00ECEAC9CA12B842E0934F3EBAB2F7C5AEDE45C05212247192445ED0C8F82EC34409DBF1E196D54BC76ED569657F88EFBD8BDB566275949D35F4AB00A8210ADAB048A07711B0E43C499264B254A6C663D88CED35DA96DBA691';
wwv_flow_imp.g_varchar2_table(31) := '7DCFCDD6F6D312A84F00B8629336C29DB4D6AB08F8F4CB2FAF4688444A52592D5849016CC5E64ACC296A468CEF2FBDFC4A51DBECAC260275D8529F00C8B0145907EA2B5628764EAFBDFE852B60AEEFEA51047CE6B3AF5E77F6622F0995E472B1BBBA8FD8';
wwv_flow_imp.g_varchar2_table(32) := '88AD218685FA1ED2560D6546F6BD06FEDA104FA03E0110EF43BB3546123B0B51FAF9D7DF58387A7EA83711C02C30341192584932E744EAF9846DD81862113E7FE67361E227A4BDA3CB8CECFBD1EC5BECBF169B370A0033572D01ECC10E92E0C822804448';
wwv_flow_imp.g_varchar2_table(33) := '420C89250996641352B664196CC2B6903EF1159F43CAB6506664DF5B888F36DE26B05100B8767D8E544174CE23FE9322E0D5138931841C8996A41352B644196CC1A690BEF0D1E41F42CA32FD12A8C7B38D02A01E07EAB0444194220E8A80F64480C9FFE3';
wwv_flow_imp.g_varchar2_table(34) := 'A053BF37E113E4B485AA27A000A83E446319A80868470498FC4DFE638D4E69BCADA91505404DD1D0967B028A80FA4580C9DFE47F7FB1FAA769020A80A6C3B7DDF8DA9F5A5004D42B024CFE26FFED23CFE835EBF25F0150573C8A59D3C2530B5B44403180';
wwv_flow_imp.g_varchar2_table(35) := '053AE26139EE1D8774C5437824E690B27BCADCFAB70BAEB589EDF870ED588BFB46F6BDC57869F33A0105C03A234B1C482056049448822571904049A4217D220248522165B794A1EDA57FBB60DE263663FB7C5FCBEF47F6BDE5B8D5667B6DF628006A8B88';
wwv_flow_imp.g_varchar2_table(36) := 'F63C211023027227C127C615D8412225A1867445828EFB4766C26E068D9E00E11AC29F3811AF90B29691C0D10414006711081B0CCFAAF8A108811811C060DD5B24492A249710D8F81F52EEA14CDA9B41D888AD0F6DF7F117F113E2498FBE87F86D995002';
wwv_flow_imp.g_varchar2_table(37) := 'F59553009CC524ED6078D6B41F76138811013F78F6FEEEFE6A6B80C44A9259B38B5590B85580E516498021A202DBB071B9B5B68E8EEC7B5B91D2DA2D0414005BA859E73002A1228024789891193B26C19268D7BA0849D86B6DC41CC7266C8BA9D34BD991';
wwv_flow_imp.g_varchar2_table(38) := '7DEF258625FCA8B10F05408D51D1A64502880006DDC542770753CE82EF9AABE67F12EDA75F7E79D19E9402684D4C600B362D1AD4E8C135DF71AB57DFF1CDAD6F020A80BEE3DBAD770CBA249E25074306EFA5FA351F2B258058025FE31062CB5A1B351E0F';
wwv_flow_imp.g_varchar2_table(39) := '1190BDFA5E633CDAB6A94EEB150075C645AB0208BCF4D22B01A5FA2CC22AC89A004AB90A708B223660CBADE32DEF0FE187106DD9476D1F9B800260ECF837ED3DC9A76907321BFFC9271F65EEE1741A5984E59DFDF7F63D96ECA762D51DD46A9C02A0D6C8';
wwv_flow_imp.g_varchar2_table(40) := '68D72A81B59967C80C6EB5938A0BE44D400F8E9710110F3DF9F79C80DF483AE7E1A71C04140039A8DAA6040621D0F32ACC9AF8E9D9F7414EDF426ED6DB8D02A0DED86899042420010948201B01054036B4362C0109484002A313A8D9FFB10580B7D96A3E';
wwv_flow_imp.g_varchar2_table(41) := '37B54D02129080043212185B00F8A06DC653ABA6A60D744DD1D016098C43A06E4FC7160075C746EB921170A92719CA2C0D29D0B260B55109AC105000AC00F2B00424909B80022D3761DB3F8640EDBD2A006A8F5021FB9C8315029DAA9B889CC94FDAB27D';
wwv_flow_imp.g_varchar2_table(42) := 'F8ECFDD3B47DF0DEF74EF36DDACF4FFFB2513E95A9B6230109D449400150675C8A5B15914FE4949ACC00001000494441548ADB668757080428367E088924FFC3671F9CD8F83C6D972D4EFBF9F713D8284F5DF65F96F5B304241042A0FE320A80FA63A485';
wwv_flow_imp.g_varchar2_table(43) := '12908004242081E4041400C991DAA004242001098C4EA005FF15002D44491BCF0804AC7E9F95EFF5430DCBF335D8D06B7CF54B02B90928007213B6FDE4047C5EE174E2413DEED527871BD92036604B64358B4BA073026DB8A70068234E5A29817B023C9D';
wwv_flow_imp.g_varchar2_table(44) := 'CF13FB24DEFB1D15FCC1161E18C4B60ACCD10409482090C03E01E0542C10B3C524B09F00336D9ECEAF75D91DDBB071BFA7B62081B609B462FD3E01D0DCCDD8E60C6EE53CD2CECC0448ACCCB4B776F3FA2FBC767AEBCBBF7CFAFAAF7DF5F9F6BBBFF39BA7';
wwv_flow_imp.g_varchar2_table(45) := '699BF65386B25BFBC1466CDD5ADF7A12904039023F57AEAB1A7A72C9A2862868431C01122A8935AED6E9442227B193E4BFFEEB5F3D7DE5CB5F3ABDFEF9D79E6FF3F6A6FD94A1EC7D9D3BB1802098970B798FADD81C52D63212E88F403B1E0D2600DA098C';
wwv_flow_imp.g_varchar2_table(46) := '964A00022452122AEF43B729F193C849ECA1F52ECB5117418018881502D88CED976DFA590212A8878002A09E58688904CE08904049A4673B173E90A449D67B13FFB52EB608016CC7876BEDB94F02BD1268C92F05404BD1D2D66108903849A0A10EB3D44F';
wwv_flow_imp.g_varchar2_table(47) := '920E2DBFB51C7D203442EBE383DF0E08A56539099425A00028CBDBDE24104480C41952705AEE67B93EA47C8A328800561A428540A82F296CB30D091C4BA0ADDE15006DC54B6B1313A8F17B21CCFE43DC2401E758EE0FE99B3208010408EF9736BEB618EA';
wwv_flow_imp.g_varchar2_table(48) := 'D3523B1E938004D2125000A4E5696B8D11A8ED7B2124CA9019338997047C34EE7B01F20BAFAD9A814FDE0A58C56481C609B466BE02A0B588696FD70448946B0E92FC49BC6BE54A1DC7166C5AEB2FC4B7B5363C2E0109A423A00048C7D29624B08B00B3FF';
wwv_flow_imp.g_varchar2_table(49) := '900648B821E54A9609B1895B01AE02948C8A7D9525D05E6F0A80F662A6C59D1208992173DFBF56F7F926C29A6D213EAEB5E1710948200D0105401A8EB622815D044266FF24FF1AEEFBDF72946F22ACDD0A7015E0163DF7B74EA045FB15002D464D9BBB23';
wwv_flow_imp.g_varchar2_table(50) := 'F0C9271FADFA5473F29F8C7FEBCB5F9ADEDE7C7515E0261A0F48A02801054051DC762681EB0498195F3FF2B0F7AD2FFFF2C39BCAFFBA0A507980342F1381369B5500948E5B6DDF3B2BEDBFFD3D2110B2FCDFC2EC7F72ECAD805580A9ACAF1290C0710414';
wwv_flow_imp.g_varchar2_table(51) := '00A5D9D7F8CB33A519D8DF1981B5E5FFB71A99FD4F4E85AC02781B60A2E56B0F045AF54101D06AE4B4BB1B026BCBFF5B1C7DF6FD0F4F6CEF7EF7EF4EDFFAAB6F9F6D7FFC277F7EBAB6CDCBBD7B576FDA6827D686B756560172F81C6BA3E525303A0105C0';
wwv_flow_imp.g_varchar2_table(52) := 'E86780FE1F4A20E47BF16BCBFF24689235097C4AECDFFAEBBBA47FB77DE7BB7F7F7AF6833B3130DB6E393C2F47BD69A3ADE7EDDE898977EFC4017DDE6A87FDAC02F0BAB485F8BE54DF63B909B85C1946B8DD520A807663A7E51D10589B095FFB5A1DC997';
wwv_flow_imp.g_varchar2_table(53) := '243C257C12F4771E137D6E248804FAA24F440136BC7B43105CB33DB77DB69F92800F2CA5A459635B0A801AA3A24D127824F0F9CF3FFCCE3E499F647BBFCD66F68FC50E7BB91404888150637C0E209494E56A26D0B26D0A8096A3A7EDCD13587B00F0FB77';
wwv_flow_imp.g_varchar2_table(54) := 'F7F2A7A44FB265ABD9E9EFDCAD444C2B0335DBA96D1290C0E9A400F02C9040C50448F86C159B78D5346C66BB7AB0C44E57AF4B50B68F53DB0814006DC74FEB1B27B0F60C40E3EE2D9A9FD5F74F2D76ED410948E08E8002E00E82FFB740C011BD852869A3';
wwv_flow_imp.g_varchar2_table(55) := '044622D0BAAF0A80D623388CFDD7D7743FFDF2CB8B0446FEAAD957FEC52F9DBEF15BBFF17CFBF7BFF7CEE93FDC6DBCFED17FF983D37C63DFB4CDEBF07E1170C707B3AE5054C34D615D4D280E304401700074BB2C47A0D6411C61F2C17BDF4B068264CF36';
wwv_flow_imp.g_varchar2_table(56) := '2571923BEFBFF1DB7702E071E3F85B77A280D7CB8ED9376DF33ABCA72D36C4001BE52EEB6FFD0C83909F42DEDA7ECE7A2FBDFC4ACEE60BB57D5D5817EABCF16EDA375F01D07E0CF56081C0DA53F60B55B31DFAF0D9FBA71F3EFB20AEFD2B13351231499E';
wwv_flow_imp.g_varchar2_table(57) := 'E4CC2B1BFBD8E21A0F2B8D1860A39FA94F044158EDDBA5F83A606D22A0367B6ED3F38804B61350006C6767CD0A087CE6B3AF2E5AC10A402D83F934EBC7A645A3AF1D7C9CA891DCE70998CFD78A97D847DF0802C40042806D6BBF88805A56038813F62CF9';
wwv_flow_imp.g_varchar2_table(58) := 'B276DE2DD5F5581F047AF04201D0431407F621641996C19C41FD484C9B66FD8F06DF27DADFFA8D13899F8DCF8F87AA794108B04D6260AB61C4EA68C1860D5BEDB79E045A22A00068295AD76C7D9C195E3B34CABEB50701E1C092FB1122803E99D96E99F5';
wwv_flow_imp.g_varchar2_table(59) := '93E849F86C24573EE34BED1BB64E4260CBAA00091866B02BED2B422D24569FF9DCF2CA5369BBEDAF34813EFA5300B41EC72BF7865B7729D6FED75EFF425095D22280992C7D0619372B44A227E9B3F17E76A8A9B70881FBED6EF5628BE1B083E196BA5BEA';
wwv_flow_imp.g_varchar2_table(60) := '0427FF95DB4E5BFAB68E048E20A0003882BA7D2627107A4F96A452626649E262261BEB2833E6D613FFA5CF88806945E0F2D8DA6718C272ADDCD3E371CA3834F9D38FB37F288CBDF5E2BD02A097480EEE078372C8AD0030E51601242C12177D856ECCF4EF';
wwv_flow_imp.g_varchar2_table(61) := '93E46FFF466895E6CA6D1502B084699CC3E1F7C66292FFCFBFFE469C19969640C5041400150747D3E20884DE0AA0D55C22806442C2A28F908DC4CF8C9F2DA47C0F651002F8CB6A47A83F30856D68F9D072B41972CF9FF658650A79E894B26E3D13E8C737';
wwv_flow_imp.g_varchar2_table(62) := '05403FB1D4933B023133B4D422202699DC997AFF0B7D244244009F47DAF0192110230248D4304EC589B66833A43D923FAB4C21652D2381560828005A8994760611608676840860893A3499E008898F04C8FB913718C02294018C49DCA1E56F95A30DDABA';
wwv_flow_imp.g_varchar2_table(63) := '757CBEDFE43FA7E1FB9E0828007A8AA6BEDC13282D0248FE2C51DF77BEF287992FB37E12DF4AD1610EC30226A10E93B8611E5AFEB29CC9FF92C8C6CFE18F596CECC06AB90928007213B6FD430894120124A2D8E48F0838044AC59DC2E4FE21C8C0AF0CC2';
wwv_flow_imp.g_varchar2_table(64) := '1CF6B12E99FC63892D948FFBA2C542432D1DEACB5605405FF1D49B1981DC22800444229A7579F32DCBDC31B3DC9B0D757E80D5005885B8097B6210529632267F28B849E0050105C00B16BEEB90402E1140E22101852023A191D842CA5AE6748215CC4258';
wwv_flow_imp.g_varchar2_table(65) := '100362B156B6E9E4EF52FB5A788B1DEFAD2305406F11D59F2704528B007E4888C4F3A4A32B3B486424B42B87DCB5400066B05B28F2FC10B12026CF775CBC693AF9E38B4BED5070CB40E04100A83033A0B5C99A08A414017C7D30C4371218892CA4AC659E';
wwv_flow_imp.g_varchar2_table(66) := '12801D0C9F1E79BA0711F074EFE9D47CF2BFE694FB0E22D05FB70F024085D95F64F5E8098114222064B9998E495C2430DEBB6D27004358AEB5C0370348F6F3727C66FF7CDFADF77ED5EF1619F7F74CE04100F4ECA1BE496046608F0820F9DF9A69CEBA38';
wwv_flow_imp.g_varchar2_table(67) := 'F1443B896BBECFF7DB09C012A66B2D90EC8911E54CFE50704B49A0545B25E7E30A8052514DDD8FB76D3613DD2202482CA1C9DFA7FD3787E66645988688006264F2BF89D1030D102839B42B001A3821AE9A5852265E35A0ED9DB12280C412E231892AA49C';
wwv_flow_imp.g_varchar2_table(68) := '65E209C07659043C5C14AC0484B4EEB27F0825CB3C10E8F3AF02A0CFB8EA5500815811B0D664C8BDEAB5363CBE4C609971F8DCC9E4BFCCD9A3631050008C1167BDBC41209508203171AFFA4637EE4E4480150058EF69CEE4BF87DE98757BF55A01D06B64';
wwv_flow_imp.g_varchar2_table(69) := 'F52B98400A1160F20FC6BDBB20AC11025B1AEA39F93FDC00D942C53AA31250008C1A79FD3E23B04704EC9D919E19E28720025B98F79CFC81167E0384D26EE104FA2DA900E837B67A1649608B08201131238DECCAE23B09B00200FBD0667A4FFEA11C2C27';
wwv_flow_imp.g_varchar2_table(70) := '81390105C09C86EF8727102B024CFEC79D32B04708AC5960F25F23E4F125023D1F5300F41C5D7DDB44001140D258AB1C33035D6BCBE3DB0884C4E0934F3EDAD6B8B524D039010540E701D6BD6D04D6BEF7CFCC9319E8B6D6AD958A0071605B6A8FDF0558';
wwv_flow_imp.g_varchar2_table(71) := 'FAC78296EA7A6C74027DFBAF00E83BBE7AF74820E609697EF5EFB1DACD97AF7CE9976E1EF340590221AB008880B256D99B04EA27A000A83F465A988040CC13D26BB37FCC71F60F853A365600D896AC0989E9527D8F8D49A077AF1500BD4758FFA20884CC';
wwv_flow_imp.g_varchar2_table(72) := 'FE43669C519DB65638464D15F22D2426DE0628140CBB69868002A0995069680902210F8C0D3FFB8FB99F522268777DB002C076F7F6E6FFAE02DC4473AA30A4B78D4D7CE4B6EF893BAAB03905408541D1A4630830435CBB571C32D33CC67A7B5D7B2E83D8';
wwv_flow_imp.g_varchar2_table(73) := '1263493D2550E1A2CE532333ED19D9770540A693CA66DB23408258B37AF8D9FF1AA0038F87C4C655800303D458D72398AB001821CAFA18442064F9FFDDFFF37F83DAB29004242081DA0928002E2334F27AD0258BC13E87AC007CF37FFCE56054DA71F79B';
wwv_flow_imp.g_varchar2_table(74) := '7FB61E1B62EC6D8076627A9CA563F47C43000CFC58C4C0AE8F71CA5FF732E4E97F6ABA0200853A37C5599D71D1AA7A09DC100019A7C1199BAE17B396F5442064A6D993BF2DF81213139F036821A2C7DA384AEF37044046F79D61CFE00A6306E3D0B73149';
wwv_flow_imp.g_varchar2_table(75) := 'C199E6A1A1BADA794C4CB80D70B511774A603002E505C0608097DD753964994F99A3A1CBFF736BBC1530A771ECFB98D9FF64A9CF014C247C7D4A609C3D0A807162ADA70909C4CC3813766B5357086C8985AB005740BA6B38020A80E142AEC32908B002C0';
wwv_flow_imp.g_varchar2_table(76) := '96A22DDBD84E60CBEC9FDE42BEF24939B7F1088CE4B10260A468EBEB55025B93C17FFEC33FBADA9E3BCB11D832FB2F679D3D49A06E020A80BAE3A3750508EC590E56041408D08D2EB6CEFE696E4FCCA9EFD62B81B1FC1A5000F8E4FD58A7F8B2B77B1F06';
wwv_flow_imp.g_varchar2_table(77) := 'E33600DB722F1E4D4D80E4BF77F6BF37F6A97DB23D09942630A000F0C9FBD22759CDFDA59809BA0A503EC27B937F798BEDB10502A3D9182600CC99A39D1763FA7B6571E86BBFFA2BA7377FF18D551E8A805544C90A30FB0F696C2D6E29C45F881D969140';
wwv_flow_imp.g_varchar2_table(78) := 'AD04C204C09581B15687B44B029B09DC10BA5FFBD57FB9DA24B701D8560B5A601701927FC8ECFF6B77C2ED9FFFB365E1B6F5E1CF5D0E58B96202E399162600C6E3A2C783100849026FDE2592B5D924B8580550044022DF169AFCDF0E106DF9ACB4E57108';
wwv_flow_imp.g_varchar2_table(79) := 'B43D3B56008C73A6EAE90E02DFF89D7F15543B2441DD377463B5E1FE987FAE1240605D3D70B1734AFE6FFEE2172E8EF85102B7096C3BD2F685AC00D816756B0D42609E44BEF1AFD745002B004189AAED8943F1E8C314B66B1DB3F4BF56C6E31290C00301';
wwv_flow_imp.g_varchar2_table(80) := '05C00307FF4A609500B70242120C898A84B5DAA005820870DF1FA66B8589CD34FB5F2BEB71099C1318F3930260CCB8EBF52381B527C149FA8F45EF5F48306F067C2B808445E2BAAFE49FCD046018725B8598109B988ED6621FD3966525D0220105408B51';
wwv_flow_imp.g_varchar2_table(81) := 'D3E643097C2DF00133121709EC50631BEE1C76300C71E1DA331A97E22DA41DCB8C496054AF1500A346BE52BFF975B69FFEF847A70F9FBD7FFAE0BDEF65DFB66020B1843C0F40DB24301219EFDDC209C00C762135BEF6ABBF1252EC6A9912E718E732E7F4';
wwv_flow_imp.g_varchar2_table(82) := '5503DC2981030928000E846FD7E70418247FF8EC83D34F7FF2A353EDCBB38880D0C4432223A19D7BEBA75B046005B35BC7E7FB8941ECD2FFBC7E89F79CCB9CD3880DCEF1127DDA470C8171CB2A00C68D7D559E333032485665D48A31241E12D04AB1FBC3';
wwv_flow_imp.g_varchar2_table(83) := '24341F0CBC47B1F80746B05A2CF47810F6C4E0F163132F9CE39CEB4D18AB91DD135000741FE2FA1D64406460AC9D194A740000100049444154DFD2A716928048444F8F3CDDC38381EFFCFE1F9C787D7A74EC3D30896103F3B7039FC5A88D2CE73AE77C6D';
wwv_flow_imp.g_varchar2_table(84) := '768D6ACFC87E2B00468E7E25BE33205662CA2633484424A4D0CAF7B3DC3FFBCBD0E2DD9763C91F26A18EC21AE6A1E5B396DBF87B0E9CF33CEF92D5361B97C00A0105C00A200FE725103C13DA38D0E6B5FE45EB242412D38B3DCBEF58E626F12D97EAFF28';
wwv_flow_imp.g_varchar2_table(85) := '0C6011EA298C611D5A3E7BB91D3F04C7B301D9EDB3831502631F56008C1DFFC3BD0FF92DFE7B23770CB4F7F50BFC213191A042BB22F1910059FE0EADD34B397C66D60F83509F600BE3D0F2B5970B3EF76B7744FB9A25A0006836747D18DEDB2C880445A2';
wwv_flow_imp.g_varchar2_table(86) := '0A8D0E09F03E110E744B007FD91001A19C600ADBD0F22D94EBEDDC6F81F9A58DA37F56008C7E0654EEFF1B6F7EF19473CBE13E898A8415D33642E09DDFFF83132B0231F55A2A8B6FF81893F8F10F966F677AE02FE7B945DBD8EF968F40E57706F3399EA8';
wwv_flow_imp.g_varchar2_table(87) := '650540229036238139011216896BBE2FE47D8F428084CF8C1FDF4218CCCBF0834BB09CEFF3BD042602FBEE0C4EAD74F0BA11445E01B0D1A80EC2A10B123891B87EEFDFFE9B13BF531F8B8364C98C992DB66E2DE5A7C44FF2E77D8C5D3023F9F3834B31F5';
wwv_flow_imp.g_varchar2_table(88) := '2C2B8121096C5C0A391700A913F646A3860CA04E774B80DFA9DFBA1A801078A7A15B03247A440B499F8DCFB1818515CC4CFEB1E42C1F43C0B2A7D3B900F894482420811C04DEBEBB874D62DBDAF65C089060B7B693AB1E899E84CF86AD7C8EED6B9AF5C3';
wwv_flow_imp.g_varchar2_table(89) := '2AB6AEE52520817802E70220BEBE35242081400224366E09EC150224D8771E5705B624DA4073578BD137097FDAF8BC5AE946019838EBBF01C7DD190854D064EA15F70D2E29003640B38A04F610787BE76AC0D4374280E4FBCE9D18E0959501B6E978CA57';
wwv_flow_imp.g_varchar2_table(90) := '923B1BFDB04D7DB28F6D6B5FCEFAB792B35EF3042A58715700347F16E9408B04DEBE13017B5703E67E938411046CEFDC090236C4C07CA3CCB45DD69DF6F33AAF334FF6BCE738DBBCFED6F73CE4E7AC7F2B3DEBED21307ADD497B2800463F13F4FF50026F';
wwv_flow_imp.g_varchar2_table(91) := '27160273671003F38D043E6DEF3C8A045EA77DD3EBBC4EAA643FB78BE57EC48F0FF9CDA9F85E02E5084C771F1400E598DB93046E12783BA310B8D969E10353E2C7D7C25DDB9D0466047C3B1150004C247C95400504488ECC8E49961598B3DB84E91E3F3E';
wwv_flow_imp.g_varchar2_table(92) := 'E1DBEE066D40021248464001900CA50D49201D01922549335D8BC7B4E43DFE63B8DBEB6D021E79414001F08285EF24200109484002C31050000C136A1D95405A02AFFFC26B691BB43509DC11989E50BF7B9BE17F9B9C134820000CD71CE8B6F732DCC6CD';
wwv_flow_imp.g_varchar2_table(93) := '5ABFFB3BBF79627BEBCBBF7C62CB9994699B3EBEFE6B5FBDEFF3EBBFFE55032081E404A627D493376C834F0824100086EB09D5E81D328C46668533025FF9F2974E6C246504011BC97ABE91C0A7EDACF2DD8769FFF43AD523D9B3D11E6DD3C7EB9F77E67F';
wwv_flow_imp.g_varchar2_table(94) := '87CCFF1B24A0C9E704120880F306FD240109D44180643DDF48E0D346429F6FD3FEE975AA47B267ABC323AD90800452125000A4A4695B1290800424502901CDBA24A000B824E2E7E308F828C471ECED590212188E800260B89057ECB08F42541C1C4D9340';
wwv_flow_imp.g_varchar2_table(95) := 'DB04B4FE290105C05326EE91800424208161088CBBF4A80018E624D75109484002A31258F27BDCA54705C0D279E13109484002129040A70414009D0656B72420010948E08140D9BFEDDC525000943D33ECED8E403B97C79DB1FE2F010948208A403BB714';
wwv_flow_imp.g_varchar2_table(96) := '14005181B5700A02ED5C1E29BCB50D0948E05802F67E8B8002E01619F74BA04B02CAAF2EC3AA5312D8404001B0019A5524D02E016FC0B41B3B2DDF42C03AB70928006EB3F188042420010948A05B020A806E43AB63129080044627A0FF4B0414004B743C';
wwv_flow_imp.g_varchar2_table(97) := '26010948400212E8948002A0D3C0B6E0D6271F7FB468E6A75F7E79F1B80725503B81B57378ED1AA8DDBFDAEDD3BE65020A80653E1ECD48E01F3FFE3863EB362D01094840024B0414004B743C9695C04F7FF2A3C5F65F7AE995C5E31EAC9C805F38580DD0';
wwv_flow_imp.g_varchar2_table(98) := 'DA35B0DA8005160878688D8002608D90C7B310F8E98F97937F964E6DB42C017F72E0F499CFBEBAC89C5530AF8545441ECC4840019011AE4D5F27C07DCF9099CF673EB73C785E6FDDBD12A887C04B2FBF725A7B0E806B4111903E66B6B84E4001B0CEC812';
wwv_flow_imp.g_varchar2_table(99) := '090930D0FDF0D907AB2DAECD9C561BB080041A22A0086828581D99AA00E82898B5BB42F267A00BB1D3D97F0825CBB4402054CC726D708DB4E053FD366A61080105400825CBEC22C092FF87CFDE3F31C08534143A6086B46519091C4D80DB00A1E734D708';
wwv_flow_imp.g_varchar2_table(100) := 'D70AD7CCD176DB7FFF041400FDC7F8500F99D1B0E4CFC34E218630503AFB0F2165999608704EAF3D0B30F9C3B5C235C3B533EDF3358E80A5C3082800C238596A0301063066343155192863CA5B5602AD1040DCC6D8CAB5C3351453A7ABB27E8B247B3815';
wwv_flow_imp.g_varchar2_table(101) := '00D9118FD701CB972C633280857ACFECE88D37BF185ADC7212688E00B70238C739D7438DE71AE25AE29A0AADD34DB9CDBF23D10D81EC8EEC100046277B741AEC80190BCB972C63869ACF80F8DAEB5F082D6E3909344D80739D733ED409AE25AE29AEADD0';
wwv_flow_imp.g_varchar2_table(102) := '3A96934008811D02C0F59910C02395618062C612E333CBA20C8831752C2B81D60970CE73EEC7F8C1B5C5351653A748D9CA5241119F3BE9648700E884806EEC26C0F224CB940C50318D31007ACF3F8698657B22C0B9CF3510E313D718D71AD75C4CBDAC65';
wwv_flow_imp.g_varchar2_table(103) := '5D0CCE8A3767E30A809C7407689B1909CB932C5386BACBF2E7CFBFFEC6890130B48EE524D02301AE01AE05AE8950FFB8D6B8E6B8F642EB8C534E4F63082800626859F68C0003103392B39D2B1F98F1B0FCC903512B453D2C812108702D704D706DC438CC';
wwv_flow_imp.g_varchar2_table(104) := 'B5C7351853C7B21298135000CC69F83E8800CB8F2C4332000555782CC400C78CE7F1A32F1290C08C00D706D7C86CD7EA5BAE41AE45AEC9D5C20314D0C538020A80385EC39766C6C1F223CB90A13058DE649993012EB48EE524302201AE11AE15AE9950FF';
wwv_flow_imp.g_varchar2_table(105) := 'B916B926B93643EB584E0210500040C12D8800030C338EA0C28F8598D1B0BCC932E7E32E5F24208105025C2B5C335C3B0BC59E1CE2DAE41A7D7260981D3A1A4B4001104B6CC0F22C2FB2CCC80013E33E0318339A983A969580041E0870ED700D3D7C0AFB';
wwv_flow_imp.g_varchar2_table(106) := 'CB35CAB5CA351B56C3522313184E00F88D95B8D39D1905CB8B2C3386D664F992654C06B0D03A969380049E12E01AE25AE29A7A7AF4FA1EAE55AE59AEDDEB25FADCAB57F104861300FE66C5F949B22488184098519CD758FEC48C85E54B9631974B7A5402';
wwv_flow_imp.g_varchar2_table(107) := '120821C0B5C435C5B515527E2AC3B5CB353C7DF655029704861300970046FF7C4D10B17CC8322203480C1F0628662C31752C2B01098411E0DAE21A0B2BFD508A6B986B996BFA614FAF7FF56B0B0105C0166A1DD761C6C0F221CB88A16EB23CC932250354';
wwv_flow_imp.g_varchar2_table(108) := '681DCB494002F104B8C6B8D6B8E6426B732D734D736D87D6B1DC8104AECDCA3299A300C804B6C56619209831C4D8CE8C84E549962963EA59560212D846806B8D6B8E6B2FA605AE6DAEF1983AAD94EDCACEA5FBB2891D55002406DA62732C0FB24CC80011';
wwv_flow_imp.g_varchar2_table(109) := '633F03103392983A96958004D210E0DAE31A8C698D6B9C6B9D6B3EA69E65FB24A000E833AEC15E3110B03CC832616825961F59866400BAAF5370C9EABEBF847FF0256173362581A204B806B91663CE63AE75AE79AEFDA2C666EBCC86B71250006C25D749';
wwv_flow_imp.g_varchar2_table(110) := '3D068318579871B0FCC832E4F37A0597AC9EF759E8CD7BFFFF83423DD94D6A026BB18B499AA96D4BD91ED722D724D7664CBBAC06C494B76C7F041400FDC534CAA3984180018619475407169680048A10E0DAE41A0DED2C56FC87B65BBA9CFD6D27A000D8';
wwv_flow_imp.g_varchar2_table(111) := 'CE6E989ACC945866648019C6691DED9EC04B2FBDD29D8F5CA35CAB5CB3DD39A743C909280092236DABC1B581821905CB8B2C33B6E55998B53D268130CFFB2FF5DE3FBCDFBF93573CE45AE59AE5DABD72F8F9AEB5E3CF0B56FD46E3F6105000ECA1D741DD';
wwv_flow_imp.g_varchar2_table(112) := 'A5418063CC283A7073B30BA32691CDC0AC580D01AE5DAEE15B0671FCD6B13AF677FC70511D804F0A80D48168EC8978660B2C19CE070A5605EEF77DEED5D474AA6B0F5FAB334A832490880049FE8D37BF78BA767D27EA226333EB8369C6CE87685A01903A';
wwv_flow_imp.g_varchar2_table(113) := 'CC0D8A5644C034503058B07CC8BED4685A6CEFFF0DF82D805E86DDB5D88D24FEBCBE5B1C7DF2DBAC00C8CFB8FE1E7A19F137905E7B12FABD7FE8EC6B80010235A0C806D2E5AB7417BBF2082BEF51F3F6125000EC25D843FD5E46FCC858F0B3A8215F835C';
wwv_flow_imp.g_varchar2_table(114) := 'FB3E7964B7C7161F58EC5D8227F6FE18CE25153F8F4440013052B4F5F59E00833E3F874A02B8DF51FD9F4115DA8EB8FCCFBFFD5FABB559FDE117F11082AB852D501D010DDA4F4001B09FA12D344480C19E419FC13FD4ECBF094826A16D6D2B37F2B43DBF';
wwv_flow_imp.g_varchar2_table(115) := 'EF0841CE8B6DB1B19604DA25A0006837765A1E4980419EC13EB29AC50F25B06DF563ED01C04B97382F58156275E8F2989F6B24A04D290828005250B48DAA0930A833B833C86F31D487C9B6503BB6CE9698B12AC4EA1042F158EBED5D0265082800CA70B6';
wwv_flow_imp.g_varchar2_table(116) := '978308309833A833B8EF31A1AB0701F78068A0EEDE582114396F1A70755813753C0D0105401A8EEDB692FF16EB616C18C419CC531870FC730029BC18A38D14BFDEC879C3AA11AB476350D3CB11092800468CFADCE76DB758E72D54F79E419BC19B413C95';
wwv_flow_imp.g_varchar2_table(117) := '715B969453F56D3B7104FEE66FFF775C851BA5593562F5082179A388BB0F2160A7A90828005291B49D2A08305833683378871AC42FC2CD7F2AF556BDBD4BCBB7DA757F3A02215FFF23DE313D222439AF62EA5856022D105000B410256D0C22C020CD601D';
wwv_flow_imp.g_varchar2_table(118) := '54F8B110899F9F3EE6A752D71283B7011EA135FE721FEFCFC6FD3B179C57AC2AB1BAD4B8FBCD9B7FD3818E6F67DEF479E70105C04E80563F9E008332833383748C35247F127F681D6F0384923AAEDCDAF23F31C73AE2CE3F78B526FA283B6DAC2AB1BA84';
wwv_flow_imp.g_varchar2_table(119) := 'D09CF6F95A11810E6F67E6A6AB00C84DD8F6B3126030665066700EED88419FC19F2430AF332587F9BECBF7DE06B82452CFE7D8E57FFEC1ABADAB019C77F5783E9225FA9A92C0A10240C19632947DB415734E30086F99F533E833F85F12631FE2E072FFFC';
wwv_flow_imp.g_varchar2_table(120) := 'B3B701E634EA7A1FF2E33FC4F8D26A846088F89BD7E3BC63D589D5A7F97EDF4BA02502870A006FD9B474AA94B135E49C60D065F065108EB18A419EC17EA90E65968E731BC055802542C71C63F64F6C967A5F8A2DE705AB426B0270DE3EAB4EAC3E2144E7';
wwv_flow_imp.g_varchar2_table(121) := 'FB7D9F8F802DA72570A80048EB8AAD8D4080C1964197C137D45F0675067706F9B53AD7668897755C05B824D2C6E7B5F8137B56879684C2354F11A29C97D78EB94F0235135000D41C1D6D3B23C020CB607BB673E5038339833A83FB4AD1E787110CCF3F5C';
wwv_flow_imp.g_varchar2_table(122) := '79C34CD355802B600EDAC5EC3FF4E1BF1013110A9C372165A7329C97AC4AB13A35EDF3353501DB4B4D4001909AE8637B31F7B21FABF8728300832A832B83EC8D225777338833985F3DB8B0937A0B87EF0FB90A708FA18A3F6BC91F23D7441D65E61BE70D';
wwv_flow_imp.g_varchar2_table(123) := 'AB4631F5589562750AA13A6FCBF712A895800220536442EE6567EABAAB66194C1954195C431D63D066F066100FAD332FC76A016DCCF75DBE7715E092C8319F99FDAFF58CA023A66BE52E8F5387D523EA5F1E5BFA8C50E5BC5D2AE3B17802D6484F400190';
wwv_flow_imp.g_varchar2_table(124) := '9EA92D2622C020CA601AD31C8335833683774CBDCBB2B473B9EFF2F337FFF42F2E77F9B9308190D9FF5E93109221E7C3BC1FCE5B56349C046B0000100049444154AD58BD9AEFF7BD046A22A000A8291AADDA9261B983C19341340609833483754C9D5B65';
wwv_flow_imp.g_varchar2_table(125) := '11106BAB00D40D998152CE2D3D8110F6A9CE09CE2B569542CE89C95356AD58BD42C84EFB7CDD4AC07A3908280072501DADCDC40F3C90FC193C433132283338334887D6092947F27852EEC25766A03E10F88452F61D30877DF68E661D200A595DBA7A5ECC';
wwv_flow_imp.g_varchar2_table(126) := 'CA5DBE45C82A022EA9F8B906020A8083A370914F0EB6E6F8EE3F78EF7BA798E4CF60CCA0CCE09CDA7ADA445C9CB57B65B5C30702CF0815F910C29C7323B528C439DAA46DDE876E8A805052D7CBB9370F0105401EAEC1AD5EC927C1757B2B183B4B621066';
wwv_flow_imp.g_varchar2_table(127) := '30CEC9813ED6DAE781C090E5E8B5763C1E4600D6305F2B9DF3DCA06D569D9E08C405A310013E13B000C843C50928008A23B7C36B0448FE0C90D78E5DEE63D065F06510BE3C96FA33AB00212280E5681253EAFE6DEF9C008C617DBEF7E9A790983DAD15B7';
wwv_flow_imp.g_varchar2_table(128) := '877383D5A798BE42CFF1384B7A2FAD7FB90828007291B5DD2802A10323832D832E836F54073B0A2334101D6B4D9098B837BD56CEE3DB08C016C66BB58915315B2B97EA387D715E86B4C7ED2DC46E4859CB482037817605806BE7B9CF8D62ED870E880CB2';
wwv_flow_imp.g_varchar2_table(129) := '0CB6C50C9B7544DFB38F37DF86DC9BBE59D9038B0442D986C66AB1B3C8839C97AC4A213ED6AA7EF2C9476B453C3E23E0DB7C04DA15003E3D97EFAC28DC72C8EC9FC19541B6B069CFBB63C52124B1706F9A65EAE7157D9384004C61BBD6183122566BE572';
wwv_flow_imp.g_varchar2_table(130) := '1CA75F56A7D64400AB003E0B902302B6194BA05D0110EBA9E5AB241032FB3F72509F434380AC0DEE9467999A84C57BB7FD046009D3B596880D315A2B97FB38E7EB5A1F21A277AD8D318EEB654E020A809C743B69FBE8C5961A06F52994CCF0A6F74BAF24';
wwv_flow_imp.g_varchar2_table(131) := '2C12D752198FAD1380212CD74B9E4EA1B109696B4F195602D64400AB007BFAB0AE0452105000A4A0D8791B391FB758BB1FBA36901E819EDB1121FD92B8486021652DF39400EC60F8F4C8D33DB59D27AC463CB5D23DB1042C9F978002202F5F5BDF4920FB';
wwv_flow_imp.g_varchar2_table(132) := '40BA41DD84CCF026B7496024B2E9B3AF61046006BB90D224FF9A5689B0997364EDDCF5390048B91D49400170247DFB5EFDD53F06D2AC9836DEDF20E19078426C239191D042CA5AE6748215CC42581003621152D632AD11D0DEDC041400B909DB7EB70448';
wwv_flow_imp.g_varchar2_table(133) := '3C6BB3BCC979121A896DFAECEB75023082D5F5A3E77B614F0CCEF7FA490225086C9C3994302DA20F0540042C8B4AE092000F9E91882EF75FFB4C62FBE69FFCC5891FB4B9767CE47D30810D8C4238C01CF621652DD32681BAADDE70EFB042871400150645';
wwv_flow_imp.g_varchar2_table(134) := '93DA22402222218558CD77D9BFF9A77F71BFCC1D527E8432CCFA61029B107F610DF390B2969180046E135000DC66E31109041320219198422B30D325F18596EFB51C0C6011EA1F8C611D5ADE72AD12D0EE120414002528DBC71004484C24A85067497C2C';
wwv_flow_imp.g_varchar2_table(135) := '7BB3FC1D5AA7B6725BEF84E233BEC320D427D8C238B4BCE55212D81AE99436D8566A020A80D4446D6F680224281255280496BD59FE66261C5AA7A6725BEE84E22B3EE37BA82F30856D6879CBA526B025D2DB6DD85A539912474E0110C7CBD212582540A2';
wwv_flow_imp.g_varchar2_table(136) := 'E2EB69AB0567059809FFE17FFBEF5D3F1B40E2C7477C9DB9BEFA1696305D2D6881E109B42153EA099302A09E5868494704F87A1A892BD6259223499264195BB7D6F25B96FB275F6008CBE9B3AF95134892812BF7B123F314001D055357EA2240E222816D';
wwv_flow_imp.g_varchar2_table(137) := 'B10A21D08308E03E7FEC72FFC48B9F5C86E1F4D9D70608B806DF40905E98A80078C1C27712484E8004F6C69B5F3C710F3BB67144406C9DDACAC7DCE79F6C8715C93FFBAF404E1DFA5A15018D29474001508EB53D1D44A0864909F7B0B7AE061C84ED906E';
wwv_flow_imp.g_varchar2_table(138) := '61042B93FF21F8ED7430020A80C1023EA2BBB5DC96643580992D33DC547178F6FD0F533515DD4ECABE61021B18451B62858E08E84A49020A8092B4ED6B7802CC6C99E132D34D01E35B7FFDEDD31FFFC99F9FBEF557DF3EBDFBDDBFBBDF52B47BD906C99E';
wwv_flow_imp.g_varchar2_table(139) := '8D7ED8EEFBBCEBFBB2DC96CFB080096CB6D4B78E0424B08D8002601B376B4960170166BA3C1B40F2DBD5D063E5673FF8F0F49DEFFEFDFD4672667BF751104CAF24F0697BACF6FC65DACFEB549ED779B2476CD00FDBF38A3BDE38EBDF01AFD3AABA559680';
wwv_flow_imp.g_varchar2_table(140) := '02A02C6F7B93C0190184002280EDEC40820FDF791404D32B097CDA1008F36DDACFEB549ED754C97EEECE94F89DF5CFA9F87E480207DF9F54000C79D6E9744D04EE45C0E75E3D2102D86AB22DA52D26FE94347B6C6B409F0E7E42590130E039A7CB751298';
wwv_flow_imp.g_varchar2_table(141) := '84C0FDC3709F7DB54E23375865E2DF00CD2A12284040015000B25D482086000FC32106523E2310D37F8AB2247D563310332EF5A720DA7F1B7A589E8002A03C737B944030814908904849A8C1150F2A48E2C756923EB623660E32C56E2F081CBCDA7C618D';
wwv_flow_imp.g_varchar2_table(142) := '1F6B20A000A8210ADA208115022452122AAB022458C400C976A55AF6C3D8802DD8846D247E6CCDDEB11D441338F879B3157B3D7C040105C011D4ED53023B0890601103245B922E09988D64BCA3D9A0AAF4415FF3848F2DD814D480852420816A082800AA';
wwv_flow_imp.g_varchar2_table(143) := '09858648601B011230DB24081005246812F5B491B8A7ED562FD3F1E995BAB4C3469B6CF4415F26FC5B14DDBF8580758E21A0003886BBBD4A202B011234897ADA48DCD34622BFB64DC7A757EAD20E5B56636D5C021238848002E010EC762A01094840020F';
wwv_flow_imp.g_varchar2_table(144) := '04FC7B140105C051E4ED5702129080042470200105C081F0ED5A021290C0E804EAF37F9C2F4C2A00EA3BFBB4683381712EDCCD88AC588CC04B2FBD52AC2F3B4A49609C2F4C2A00529E37B6154D8027CE6F55E229F45BC7AEEF1FE7C2BDEEBF7B6B22B074';
wwv_flow_imp.g_varchar2_table(145) := '6E63A70F5742C1ED4802690580E3EF91B16CB2EFA524CF53E84D3AA5D112B8234082BF250296CEFBBBAAFE2F812204D20A0057608B04ADA74E1824F94ADA7C4064D0E4BBE73DF9A92F6312E02B959CDB9CD310E095735B710B8DD3C9BFC712482B008EF5';
wwv_flow_imp.g_varchar2_table(146) := 'C5DE1B26C08088106063D0441834EC8EA64BE03901CE6DCE69CFEDE7487C5392C0C2CABC02A06420EC4B02551270E9AECAB0746F940E1621B07079772A00163C2E42DC4E24D012818529424B6E68AB04241045E000015022393BA0459D05169680042450';
wwv_flow_imp.g_varchar2_table(147) := '9880DD1D4FE0000160723E3EEC5A200109484002A3133840008C8E5CFF252001098C4E40FF6B20A000A8210ADA20010948400212284CA0030150E29982C251B13B094840021D13D0B53A087420007CA6A08E53492B2420010948A025021D088096706BAB';
wwv_flow_imp.g_varchar2_table(148) := '04242081D109E87F2D041400B544423B24200109484002050928000AC2DED49577383661B3920424502701ADAA878002A09E585CB7C4671CAF7371AF0424200109EC22A000D885CFCA1290800424104EC09235115000D4140D6D918004242001091422A0';
wwv_flow_imp.g_varchar2_table(149) := '0028043A69373E179014A78D4940026508D84B5D04140075C523CC1A9F0B08E364290948400212B849400170138D072420010948201D015BAA8D8002A0B688688F042420010948A00001054001C87621010948607402FA5F1F0105407D31D12209484002';
wwv_flow_imp.g_varchar2_table(150) := '12904076020A80EC88ED40021290C0E804F4BF46020A801AA3A24D12908004242081CC0414009901DBBC04242081D109E87F9D04140075C645AB2420010948605402857EEC4D0130EA09A6DF12389480BF667528FEA29DDB5934814297C7F002A010E7E8';
wwv_flow_imp.g_varchar2_table(151) := 'F85B41027D132834C5E91BA2DE49601781360440C6B12263D3BB02636509C41150CAC6F1B2742902F6532F81360480635BBD679096554240295B4920344302CD10684300348353432520010948E00501DFD54C4001507374B44D02129080042490898002';
wwv_flow_imp.g_varchar2_table(152) := '2013589B1D9180F7AA468CBA3EDF26E091BA092800EA8E8FD63545C0FBF04D85EBCE5825DB1D04FF1F96800260D8D0EBB80424A064CB790ED876ED041400B54748FB24200109484002190828003240B54909484002A313D0FFFA0928004EDE05ACFF34D5';
wwv_flow_imp.g_varchar2_table(153) := '420948400212484D400170F22E60EA93CAF6242081D109E87F0B0414002D44491B25200109484002890928001203B53909484002A313E8CFFF3E6F152B00FA3B53F54802129080049212E8F356B10220E9496263129080044627A0FFAD105000B41229ED';
wwv_flow_imp.g_varchar2_table(154) := '948004242001092424A00048083369537DAE382545646312E8F3CE6CDB71D5FA760828006A8D95235BAD91D1AE8A08A8932B0A86A634474001D05CC8345802129040AD04B4AB25020A8096A2A5AD12908004242081440414008940DA8C04242081D109E8';
wwv_flow_imp.g_varchar2_table(155) := '7F5B0414006DC54B6B25200109484002490828009260B41109484002A313D0FFD60828005A8B98F64A4002129080041210500024806813129080044627A0FFED115000B417332D96800424208192043AFDC1090540C993C8BE242001097449A073A73AFD';
wwv_flow_imp.g_varchar2_table(156) := '61360540E7E7ADEE49400212908004AE1150005CA3E23E0948400212082660C136092800DA8C9B564B40021290800476115000ECC2676509484002A313D0FF560928005A8D9C764B40021290800476105000EC80675509484002A313D0FF76092800DA8D';
wwv_flow_imp.g_varchar2_table(157) := '9D964B400212908004361350006C46674509484002A313D0FF960928005A8E9EB64B400212908004361250006C04673509484002A313D0FFB6092800DA8E9FD64B40021290800436112827003AFDC7143651B792041A27D0E94FA3371E95D2E6DB5FEB04';
wwv_flow_imp.g_varchar2_table(158) := 'CA0900478CD6CF15ED97C07302EAF9E7287C23816609941300CD22D270098C4440A53E52B4E7BEC6467E5ED7F76D125000B41937AD96402602CEED3381ADBE59235F7D88921BA800488ED406252081E308388F2DC3DE5E7A2050B500F052EEE114D30709';
wwv_flow_imp.g_varchar2_table(159) := '9424E03CB6246DFB6A9B40D502C04BB9ED934BEB2520813E09E8551F04AA16007D20D60B0948A01E02AE2BD6130B2D399A8002E0E808D8BF0424509080EB8AFB61DB422F041400BD4432A31FCE9932C2ADA869E35C5130344502050828000A406EBD0BE7';
wwv_flow_imp.g_varchar2_table(160) := '4CAD4730CC7EE31CC669F452FADF0F813801E008D14FE4F544021290800486261027005C231CFA64D1790948607402FADF13813801D093E7FA220109484002121898800260E0E0EBBA04242081180296ED8B8002A0AF78EA8D0424200109482088800220';
wwv_flow_imp.g_varchar2_table(161) := '089385242001098C4E40FF7B23A000E82DA2FA2301094840029D1248FB24BE02A0D3D344B724200109A424605B351048FB5D7C05400D31D5060948400212904061020A80C2C0ED6E9940DA05AEE5BE3C2A01098412B05C8F0414003D46B5619FD22E7035';
wwv_flow_imp.g_varchar2_table(162) := '0C42D3252001096426A000C80CD8E625200109B44E40FBFB24A000E833AE7A250109484002125824A00058C4E34109484002A313D0FF5E0928007A8DAC7EB54BC00721DA8D9D964BA021020A808682A5A98310F0AB108304BA0D37B5B25F020A807E63FB';
wwv_flow_imp.g_varchar2_table(163) := 'E099B3C9070EFE95800424208133020A80331C1D7E7036D96150754902A508D84FCF0414003D4757DF24200109484002370828006E8071B704242081D109E87FDF0414007DC757EF243006019F75491E67EF1E26475A5D830A80EA42A2411290403401B3';
wwv_flow_imp.g_varchar2_table(164) := '5534B2B50A3F3BAD95F078EB041400AD4750FB252001094840021B0828003640B38A04242081DE09E85FFF041400FDC7580F252001094840024F0828009E20718704242081D109E8FF080414002344591F25200109484002170414001740FC2801094860';
wwv_flow_imp.g_varchar2_table(165) := '7402FA3F060105C01871D64B094840021290C0190105C0190E3F48400212189D80FE8F424001304AA4F5530212C848C05F22CA08D7A63311500064026B3DF339C90000017A49444154B31290C04804FAF92DE291A236BAAF0A80D1CF00FD978004242081';
wwv_flow_imp.g_varchar2_table(166) := '21092800BA09BB4B90DD845247247018013B1E898002A09B68BB04D94D2875440212904001020A800290ED4202E3117045AAC5986BF35804140063C5FB186F5D9C3886FBA1BD1AF443F1DBB90402082800022059642781EE2683DD39B433C056EF83805E';
wwv_flow_imp.g_varchar2_table(167) := '8C464001305AC4F537010167B70920D6D184A1AC230E5A71080105C021D8ED540212A882808B39CFC3E09BF1082800C68BB91E4B4002129080044E0A004F0209484002C31310C08804140023465D9F25200109486078020A80E14F0101484002A313D0FF';
wwv_flow_imp.g_varchar2_table(168) := '31092800C68CBB5E4B40021290C0E0041400839F00BA2F01098C4E40FF4725A0001835F2FA2D0109484002431350000C187EBFFA3C60D07559023708B87B5C020A800163EF8F9F0D18745D96800424704140017001C48F129040FF045C059B62ECEBC804';
wwv_flow_imp.g_varchar2_table(169) := '140023475FDF2530280157C18E0FBC22ECF81828008E8F8116B44AC02CD26AE4B4FB91C0912F5E3E47D27FE8FB9F000000FFFFD9A56E9800000006494441540300BA9D523B08E038C10000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5840474783939374141)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(5840476442520374149)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/administrador_nivel_acceso
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5840536000174375572)
,p_lov_name=>'ADMINISTRADOR.NIVEL_ACCESO'
,p_static_id=>'administrador-nivel-acceso'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ADMINISTRADOR'
,p_return_column_name=>'ID_USUARIO'
,p_display_column_name=>'NIVEL_ACCESO'
,p_default_sort_column_name=>'NIVEL_ACCESO'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:G_8fYQKAXqWJiGghgu2XQePLqLCsx1BAkX-vZOy9tzk'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085940Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5840656447871377409)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(5840656447871377409)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5840657132945377415)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5840656794547377411)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/desktop_theme_styles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5840660548118377430)
,p_lov_name=>'DESKTOP THEME STYLES'
,p_static_id=>'desktop-theme-styles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.name d,',
'       s.theme_style_id r',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = :app_id',
'   and t.application_id = s.application_id',
'   and t.theme_number   = s.theme_number',
'   and t.is_current     = ''Yes''',
' order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:BV99rFiD2E3hUCMQwqdJUP9mSBtytAbj6XTz8AGFmsA'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_admins
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5839791110892846858)
,p_lov_name=>'LOV_ADMINS'
,p_static_id=>'lov-admins'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT u.nombre_completo || '' ('' || a.nivel_acceso || '')'' AS d, a.id_usuario AS r',
'FROM administrador a',
'JOIN usuario u ON u.id_usuario = a.id_usuario',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:Mul5JkLgOVBp-NBn5AMJ-Rc_FEbmS3VthhV3-QYhiXM'
,p_created_on=>wwv_flow_imp.dz('20261212090907Z')
,p_updated_on=>wwv_flow_imp.dz('20261212090907Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_clientes
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5840687656103427818)
,p_lov_name=>'LOV_CLIENTES'
,p_static_id=>'lov-clientes'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT u.nombre_completo AS d, c.id_usuario AS r',
'FROM cliente c',
'JOIN usuario u ON u.id_usuario = c.id_usuario',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:eqg1bZXradOFoSHoqj6mDE1Cr0oMbow4nCS4Sy5OQLM'
,p_created_on=>wwv_flow_imp.dz('20261212090822Z')
,p_updated_on=>wwv_flow_imp.dz('20261212090822Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_direcciones
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5839790493384845089)
,p_lov_name=>'LOV_DIRECCIONES'
,p_static_id=>'lov-direcciones'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT alias || '' - '' || calle || '', '' || ciudad AS d, id_direccion AS r',
'FROM direccion',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:UwQVGO4f6LkkNFtHnPammELDXXpC8lHXSZdfSO3wuug'
,p_created_on=>wwv_flow_imp.dz('20261212090849Z')
,p_updated_on=>wwv_flow_imp.dz('20261212090849Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_marcas
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5839787697240832824)
,p_lov_name=>'LOV_MARCAS'
,p_static_id=>'lov-marcas'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT nombre AS d, id_marca AS r',
'FROM marca',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:_EFcIIB7umRy8yADRevCUEmfTFAtZhb5LIHDBul9lwQ'
,p_created_on=>wwv_flow_imp.dz('20261212090647Z')
,p_updated_on=>wwv_flow_imp.dz('20261212090647Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_productos
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5839789046508836929)
,p_lov_name=>'LOV_PRODUCTOS'
,p_static_id=>'lov-productos'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT nombre || '' ($'' || precio_base || '')'' AS d, id_producto AS r',
'FROM producto',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:MXVSu5Qu2ZFkZKiSTMr65lw3kMIW__aigEfmsoUPh_U'
,p_created_on=>wwv_flow_imp.dz('20261212090728Z')
,p_updated_on=>wwv_flow_imp.dz('20261212090728Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_sucursales
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5839789686865839925)
,p_lov_name=>'LOV_SUCURSALES'
,p_static_id=>'lov-sucursales'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT m.nombre || '' - '' || s.ciudad || '' ('' || s.direccion || '')'' AS d, s.id_sucursal AS r',
'FROM sucursal s',
'JOIN marca m ON m.id_marca = s.id_marca',
'ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:tfJ0xnJpIvQclN-fbYfXR_FPlMT9qPwjLEMliWFijY8'
,p_created_on=>wwv_flow_imp.dz('20261212090758Z')
,p_updated_on=>wwv_flow_imp.dz('20261212090758Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/marca_nombre
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5840506169310375003)
,p_lov_name=>'MARCA.NOMBRE'
,p_static_id=>'marca-nombre'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'MARCA'
,p_return_column_name=>'ID_MARCA'
,p_display_column_name=>'NOMBRE'
,p_default_sort_column_name=>'NOMBRE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:XRxSjcQMIT-JCSrBS9BSKnF-BnMVvfmoNgBT-7hS5-k'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/pedido_tipo
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5840535824439375570)
,p_lov_name=>'PEDIDO.TIPO'
,p_static_id=>'pedido-tipo'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PEDIDO'
,p_return_column_name=>'ID_PEDIDO'
,p_display_column_name=>'TIPO'
,p_default_sort_column_name=>'TIPO'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:VMVVKWDiU226qA7Bz9VDeR5WqG_lN-UUTZFUoYApWXE'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085940Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/lovs/user_theme_preference
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5840661105597377459)
,p_lov_name=>'USER_THEME_PREFERENCE'
,p_static_id=>'user-theme-preference'
,p_lov_query=>'.'||wwv_flow_imp.id(5840661105597377459)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:DLn_dOJ7xpnm9CVvk5HeeBDxUDGi5ktqZfERlWXvyAE'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5840661418566377460)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Allow End Users to choose Theme Style'
,p_lov_return_value=>'Yes'
,p_static_id=>'yes'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(5840476788990374154)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(5840471283378374049)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095248Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5840669589641377501)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10000
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5840471417078374054)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5840518715338375059)
,p_short_name=>'Productos'
,p_static_id=>'productos'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085935Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5840534284336375475)
,p_short_name=>'Promociones'
,p_static_id=>'promociones'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5839875502282102901)
,p_short_name=>'Repartidores'
,p_static_id=>'repartidores'
,p_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>13
,p_created_on=>wwv_flow_imp.dz('20261212095148Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095148Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5840849884233694372)
,p_short_name=>unistr('Rese\00F1as')
,p_static_id=>unistr('rese\00F1as')
,p_link=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>15
,p_created_on=>wwv_flow_imp.dz('20261212095248Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095248Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5840541268302375610)
,p_short_name=>'Soporte'
,p_static_id=>'soporte'
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085940Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5840504082713374636)
,p_short_name=>'Usuarios'
,p_static_id=>'usuarios'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085930Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(5840472174016374067)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.1'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>2243014446517417
,p_default_page_template=>4073832297226169690
,p_default_dialog_template=>2101883943284197310
,p_error_template=>2102634289808461002
,p_printer_friendly_template=>4073832297226169690
,p_login_template=>2102634289808461002
,p_default_button_template=>4073839297780169708
,p_default_region_template=>4073835273271169698
,p_default_chart_template=>4073835273271169698
,p_default_form_template=>4073835273271169698
,p_default_reportr_template=>4073835273271169698
,p_default_wizard_template=>4073835273271169698
,p_default_menur_template=>2532939663579242476
,p_default_listr_template=>4073835273271169698
,p_default_irr_template=>2102002977963900996
,p_default_report_template=>2540130677583398057
,p_default_label_template=>1610598304472262251
,p_default_menu_template=>4073839682315169711
,p_default_list_template=>4073837480889169704
,p_default_top_nav_list_temp=>2528231041045349458
,p_default_side_nav_list_temp=>2469215554099805162
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2127905476394690047
,p_default_dialogr_template=>4502917002193490937
,p_default_option_label=>1610598304472262251
,p_default_required_label=>1610598484065263269
,p_default_navbar_list_template=>2849019392706229583
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.1/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4073840274158169736,2000,'universal-theme',8842.261)
,p_version_scn=>'SH256:RQZ7_KKNFF7leXIrwskeQw4WaazlZwly2sNGWk8hwQo'
,p_version_scn_master=>'SH256:WOPVC8vP1TPWUxczh2dJ4mCZcNGSTzA1cn8DjR2oQjY'
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(5840470618356374038)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261212085924Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(5840475632134374142)
,p_build_option_name=>'Feature: About Page'
,p_static_id=>'feature-about-page'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:XJT0LyDPwECBH8IlgFn2KNvjd0rsRDXoOWkE0Llo7dI'
,p_feature_identifier=>'APPLICATION_ABOUT_PAGE'
,p_build_option_comment=>'About this application page.'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(5840475777585374142)
,p_build_option_name=>'Feature: Theme Style Selection'
,p_static_id=>'feature-theme-style-selection'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:QRbJopHL0jPGfJBmzVDfxlGvtK3A5q4-lkLWnG9Vv6I'
,p_feature_identifier=>'APPLICATION_THEME_STYLE_SELECTION'
,p_build_option_comment=>'Allow administrators to select a default color scheme (theme style) for the application. Administrators can also choose to allow end users to choose their own theme style. '
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(5840470938069374042)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261212085925Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085925Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Domigo'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261212085927Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212094614Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840489507956374245)
,p_plug_name=>'Domigo'
,p_static_id=>'domigo'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2675494171183407654
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085927Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085927Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5839818978593001401)
,p_plug_name=>'Indicadores Clave'
,p_static_id=>'indicadores-clave'
,p_title=>'Indicadores Clave'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2074200852440250129
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Pedidos Totales'' AS etiqueta, TO_CHAR(total_pedidos) AS valor, 1 AS orden FROM vw_kpi_ejecutivo',
'UNION ALL',
'SELECT ''Ingresos Aprobados'', TO_CHAR(ingresos_aprobados, ''FM$999,999,990.00''), 2 FROM vw_kpi_ejecutivo',
'UNION ALL',
'SELECT ''Ticket Promedio'', TO_CHAR(ticket_promedio, ''FM$999,999,990.00''), 3 FROM vw_kpi_ejecutivo',
'UNION ALL',
unistr('SELECT ''Calificaci\00F3n Global'', TO_CHAR(calificacion_global, ''FM90.00'') || '' / 5'', 4 FROM vw_kpi_ejecutivo'),
'ORDER BY orden'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_created_on=>wwv_flow_imp.dz('20261212093738Z')
,p_updated_on=>wwv_flow_imp.dz('20261212093738Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(5839819018528001402)
,p_region_id=>wwv_flow_imp.id(5839818978593001401)
,p_layout_type=>'GRID'
,p_grid_column_count=>4
,p_title_adv_formatting=>false
,p_title_column_name=>'VALOR'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'ETIQUETA'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_updated_on=>wwv_flow_imp.dz('20261212093738Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840656016682377406)
,p_plug_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors:t-Cards--featured t-Cards--block force-fa-lg:t-Cards--displayIcons:t-Cards--4cols:t-Cards--hideBody:t-Cards--animColorFill'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(5840652701705377392)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2888245825625742894
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5839820166026001413)
,p_plug_name=>'Resumen de Pedidos'
,p_static_id=>'resumen-de-pedidos'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'VW_RESUMEN_PEDIDOS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094614Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5839820279217001414)
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5839820279217001414
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094614Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821572450001427)
,p_db_column_name=>'ALIAS_DIRECCION'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'Alias Direccion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821400091001426)
,p_db_column_name=>'CIUDAD_SUCURSAL'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Ciudad Sucursal'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839820960610001421)
,p_db_column_name=>'CLIENTE'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Cliente'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821075949001422)
,p_db_column_name=>'CORREO_CLIENTE'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Correo Cliente'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839822036730001432)
,p_db_column_name=>'COSTO_ENVIO'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Costo Envio'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821644714001428)
,p_db_column_name=>'DIRECCION_ENTREGA'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'Direccion Entrega'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839822614623001438)
,p_db_column_name=>'DISTANCIA_KM'
,p_display_order=>240
,p_column_identifier=>'X'
,p_column_label=>'Distancia Km'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839820630120001418)
,p_db_column_name=>'ESTADO_ACTUAL'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Estado Actual'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839820477284001416)
,p_db_column_name=>'FECHA_HORA'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Fecha Hora'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839820780996001419)
,p_db_column_name=>'FECHA_ULTIMO_ESTADO'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Fecha Ultimo Estado'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839820839722001420)
,p_db_column_name=>'ID_CLIENTE'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Id Cliente'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821152858001423)
,p_db_column_name=>'ID_MARCA'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Id Marca'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839820364681001415)
,p_db_column_name=>'ID_PEDIDO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Id Pedido'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839822462359001436)
,p_db_column_name=>'ID_REPARTIDOR'
,p_display_order=>220
,p_column_identifier=>'V'
,p_column_label=>'Id Repartidor'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821329408001425)
,p_db_column_name=>'ID_SUCURSAL'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Id Sucursal'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821204120001424)
,p_db_column_name=>'MARCA'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Marca'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839820570088001417)
,p_db_column_name=>'MODALIDAD'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Modalidad'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094610Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094610Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839822388522001435)
,p_db_column_name=>'MONTO_PAGADO_APROBADO'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Monto Pagado Aprobado'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821714511001429)
,p_db_column_name=>'NUM_LINEAS'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Num Lineas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839822537293001437)
,p_db_column_name=>'REPARTIDOR'
,p_display_order=>230
,p_column_identifier=>'W'
,p_column_label=>'Repartidor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821936951001431)
,p_db_column_name=>'SUBTOTAL_PRODUCTOS'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Subtotal Productos'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839822163848001433)
,p_db_column_name=>'TOTAL_DESCUENTO'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Total Descuento'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839822271526001434)
,p_db_column_name=>'TOTAL_PEDIDO'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Total Pedido'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839821803549001430)
,p_db_column_name=>'TOTAL_UNIDADES'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'Total Unidades'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212094611Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094611Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5839868055465069563)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_PEDIDO:FECHA_HORA:MODALIDAD:ESTADO_ACTUAL:FECHA_ULTIMO_ESTADO:ID_CLIENTE:CLIENTE:CORREO_CLIENTE:ID_MARCA:MARCA:ID_SUCURSAL:CIUDAD_SUCURSAL:ALIAS_DIRECCION:DIRECCION_ENTREGA:NUM_LINEAS:TOTAL_UNIDADES:SUBTOTAL_PRODUCTOS:COSTO_ENVIO:TOTAL_DESCUENTO:T'
||'OTAL_PEDIDO:MONTO_PAGADO_APROBADO:ID_REPARTIDOR:REPARTIDOR:DISTANCIA_KM'
,p_created_on=>wwv_flow_imp.dz('20261212094614Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094614Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5839819651507001408)
,p_plug_name=>'Tickets de Soporte'
,p_static_id=>'tickets-de-soporte'
,p_title=>'Tickets de Soporte'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>60
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(5839819750666001409)
,p_region_id=>wwv_flow_imp.id(5839819651507001408)
,p_chart_type=>'donut'
,p_height=>'400'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'none'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(5839819824580001410)
,p_chart_id=>wwv_flow_imp.id(5839819750666001409)
,p_static_id=>'tickets'
,p_seq=>10
,p_name=>'Tickets'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT estado, COUNT(*) AS cantidad',
'FROM ticket_soporte',
'GROUP BY estado',
'ORDER BY cantidad DESC'))
,p_items_value_column_name=>'CANTIDAD'
,p_items_label_column_name=>'ESTADO'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5839819111847001403)
,p_plug_name=>'Ventas por Marca'
,p_static_id=>'ventas-por-marca'
,p_title=>'Ventas por Marca'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(5839819298513001404)
,p_region_id=>wwv_flow_imp.id(5839819111847001403)
,p_chart_type=>'bar'
,p_height=>'400'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(5839819387303001405)
,p_chart_id=>wwv_flow_imp.id(5839819298513001404)
,p_static_id=>'ventas'
,p_seq=>10
,p_name=>'Ventas'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT m.nombre AS marca, NVL(SUM(p.total), 0) AS total_ventas',
'FROM pedido p',
'JOIN sucursal s ON s.id_sucursal = p.id_sucursal',
'JOIN marca m ON m.id_marca = s.id_marca',
'GROUP BY m.nombre',
'ORDER BY total_ventas DESC'))
,p_items_value_column_name=>'TOTAL_VENTAS'
,p_items_label_column_name=>'MARCA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5839819489552001406)
,p_chart_id=>wwv_flow_imp.id(5839819298513001404)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5839819562332001407)
,p_chart_id=>wwv_flow_imp.id(5839819298513001404)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261212094140Z')
,p_updated_on=>wwv_flow_imp.dz('20261212094140Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Usuarios'
,p_alias=>'USUARIOS'
,p_step_title=>'Usuarios'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.<p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840503406173374630)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5840471283378374049)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085930Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840498858650374559)
,p_plug_name=>'Usuarioes'
,p_static_id=>'usuarios'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'USUARIO'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5840498965125374559)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:RP:P3_ID_USUARIO:\#ID_USUARIO#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>5840498965125374559
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840500977998374612)
,p_db_column_name=>'CORREO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Correo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840501773891374617)
,p_db_column_name=>'FECHA_REGISTRO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Fecha Registro'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840500181305374591)
,p_db_column_name=>'ID_USUARIO'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Id Usuario'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840500578180374608)
,p_db_column_name=>'NOMBRE_COMPLETO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nombre Completo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840501391135374614)
,p_db_column_name=>'TELEFONO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Telefono'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5840604190169377167)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'NOMBRE_COMPLETO:CORREO:TELEFONO:FECHA_REGISTRO'
,p_sort_column_1=>'NOMBRE_COMPLETO'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261212085956Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840502127746374619)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840498858650374559)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:3::'
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085930Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5840502555242374621)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5840498858650374559)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085930Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5840502999141374624)
,p_event_id=>wwv_flow_imp.id(5840502555242374621)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5840498858650374559)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085930Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085930Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Usuario'
,p_alias=>'USUARIO'
,p_page_mode=>'MODAL'
,p_step_title=>'Usuario'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1662662927374504442
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261212085927Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840494722192374378)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840490950895374355)
,p_plug_name=>'Usuario'
,p_static_id=>'usuario'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'USUARIO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840495128002374379)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840494722192374378)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5840495603982374381)
,p_button_id=>wwv_flow_imp.id(5840495128002374379)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840496973262374388)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5840494722192374378)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_ID_USUARIO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840496141321374386)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840494722192374378)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P3_ID_USUARIO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085930Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840496557878374387)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5840494722192374378)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_ID_USUARIO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840492070543374367)
,p_name=>'P3_CORREO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_item_source_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_prompt=>'Correo'
,p_source=>'CORREO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840492884890374369)
,p_name=>'P3_FECHA_REGISTRO'
,p_source_data_type=>'DATE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_item_source_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_prompt=>'Fecha Registro'
,p_source=>'FECHA_REGISTRO'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840491283234374356)
,p_name=>'P3_ID_USUARIO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_item_source_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_prompt=>'Id Usuario'
,p_source=>'ID_USUARIO'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1610598484065263269
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840491677415374364)
,p_name=>'P3_NOMBRE_COMPLETO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_item_source_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_prompt=>'Nombre Completo'
,p_source=>'NOMBRE_COMPLETO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840492426776374368)
,p_name=>'P3_TELEFONO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_item_source_plug_id=>wwv_flow_imp.id(5840490950895374355)
,p_prompt=>'Telefono'
,p_source=>'TELEFONO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840498119742374393)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5840498119742374393
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840497385726374389)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5840490950895374355)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Usuario'
,p_static_id=>'initialize-form-usuario'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5840497385726374389
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840497756082374391)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5840490950895374355)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Usuario'
,p_static_id=>'process-form-usuario'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840497756082374391
,p_created_on=>wwv_flow_imp.dz('20261212085928Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085928Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Productos'
,p_alias=>'PRODUCTOS'
,p_step_title=>'Productos'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.<p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212091516Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840518198312375058)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5840471283378374049)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085935Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840513574480375030)
,p_plug_name=>'Productoes'
,p_static_id=>'productos'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PRODUCTO'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212091516Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5840513632107375030)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:RP:P5_ID_PRODUCTO:\#ID_PRODUCTO#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>5840513632107375030
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212091516Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840516013723375049)
,p_db_column_name=>'DESCRIPCION'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Descripcion'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840515285703375044)
,p_db_column_name=>'ID_MARCA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Marca'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(5840506169310375003)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212091516Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840514937454375039)
,p_db_column_name=>'ID_PRODUCTO'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Id Producto'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840515607039375046)
,p_db_column_name=>'NOMBRE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Nombre'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840516441039375051)
,p_db_column_name=>'PRECIO_BASE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Precio Base'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5840612250605377229)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_MARCA:NOMBRE:DESCRIPCION:PRECIO_BASE'
,p_sort_column_1=>'ID_MARCA'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261212085956Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840516886443375054)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840513574480375030)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:5::'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085935Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5840517298346375055)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5840513574480375030)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085935Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5840517646417375056)
,p_event_id=>wwv_flow_imp.id(5840517298346375055)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5840513574480375030)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085935Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085935Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Producto'
,p_alias=>'PRODUCTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Producto'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1662662927374504442
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261212085933Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840509422462375018)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840505333204374998)
,p_plug_name=>'Producto'
,p_static_id=>'producto'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PRODUCTO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840509896126375019)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840509422462375018)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5840510322304375020)
,p_button_id=>wwv_flow_imp.id(5840509896126375019)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840511661206375024)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5840509422462375018)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_ID_PRODUCTO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840510893549375022)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840509422462375018)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P5_ID_PRODUCTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085935Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840511247307375023)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5840509422462375018)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_ID_PRODUCTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840507106468375011)
,p_name=>'P5_DESCRIPCION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_item_source_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_prompt=>'Descripcion'
,p_source=>'DESCRIPCION'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840506011578375001)
,p_name=>'P5_ID_MARCA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_item_source_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_prompt=>'Id Marca'
,p_source=>'ID_MARCA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'MARCA.NOMBRE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840505627340374999)
,p_name=>'P5_ID_PRODUCTO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_item_source_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_prompt=>'Id Producto'
,p_source=>'ID_PRODUCTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1610598484065263269
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840506736305375009)
,p_name=>'P5_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_item_source_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840507511230375012)
,p_name=>'P5_PRECIO_BASE'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_item_source_plug_id=>wwv_flow_imp.id(5840505333204374998)
,p_prompt=>'Precio Base'
,p_source=>'PRECIO_BASE'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840512878302375027)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5840512878302375027
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840512032829375025)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5840505333204374998)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Producto'
,p_static_id=>'initialize-form-producto'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5840512032829375025
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840512486579375026)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5840505333204374998)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Producto'
,p_static_id=>'process-form-producto'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840512486579375026
,p_created_on=>wwv_flow_imp.dz('20261212085934Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085934Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Promociones'
,p_alias=>'PROMOCIONES'
,p_step_title=>'Promociones'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.<p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840533612813375473)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5840471283378374049)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840528506051375445)
,p_plug_name=>'Promocion'
,p_static_id=>'promociones'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PROMOCION'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5840528669965375445)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:RP:P7_ID_PROMOCION:\#ID_PROMOCION#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>5840528669965375445
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840530310833375456)
,p_db_column_name=>'CODIGO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Codigo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840529979299375453)
,p_db_column_name=>'ID_PROMOCION'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Id Promocion'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840530756638375459)
,p_db_column_name=>'TIPO_DESCUENTO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Tipo Descuento'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840531177265375461)
,p_db_column_name=>'VALOR_DESCUENTO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Valor Descuento'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840531932403375466)
,p_db_column_name=>'VIGENCIA_FIN'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Vigencia Fin'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840531552523375464)
,p_db_column_name=>'VIGENCIA_INICIO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Vigencia Inicio'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5840620532534377262)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CODIGO:TIPO_DESCUENTO:VALOR_DESCUENTO:VIGENCIA_INICIO:VIGENCIA_FIN'
,p_sort_column_1=>'CODIGO'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840532354537375469)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840528506051375445)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:7::'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5840532787803375470)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5840528506051375445)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5840533130325375471)
,p_event_id=>wwv_flow_imp.id(5840532787803375470)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5840528506051375445)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Promocion'
,p_alias=>'PROMOCION'
,p_page_mode=>'MODAL'
,p_step_title=>'Promocion'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1662662927374504442
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261212085937Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840524585493375432)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085938Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840520000806375417)
,p_plug_name=>'Promocion'
,p_static_id=>'promocion'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PROMOCION'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840524928965375433)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840524585493375432)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085938Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5840525418342375434)
,p_button_id=>wwv_flow_imp.id(5840524928965375433)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085938Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840526731881375439)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5840524585493375432)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_ID_PROMOCION'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840525952476375437)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840524585493375432)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P7_ID_PROMOCION'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840526325778375438)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5840524585493375432)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_ID_PROMOCION'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085938Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840520748623375420)
,p_name=>'P7_CODIGO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_item_source_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_prompt=>'Codigo'
,p_source=>'CODIGO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840520307434375418)
,p_name=>'P7_ID_PROMOCION'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_item_source_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_prompt=>'Id Promocion'
,p_source=>'ID_PROMOCION'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1610598484065263269
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840521121740375421)
,p_name=>'P7_TIPO_DESCUENTO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_item_source_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_prompt=>'Tipo Descuento'
,p_source=>'TIPO_DESCUENTO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840521583911375422)
,p_name=>'P7_VALOR_DESCUENTO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_item_source_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_prompt=>'Valor Descuento'
,p_source=>'VALOR_DESCUENTO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840522326073375425)
,p_name=>'P7_VIGENCIA_FIN'
,p_source_data_type=>'DATE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_item_source_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_prompt=>'Vigencia Fin'
,p_source=>'VIGENCIA_FIN'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840521973974375424)
,p_name=>'P7_VIGENCIA_INICIO'
,p_source_data_type=>'DATE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_item_source_plug_id=>wwv_flow_imp.id(5840520000806375417)
,p_prompt=>'Vigencia Inicio'
,p_source=>'VIGENCIA_INICIO'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085938Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840527869388375443)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5840527869388375443
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840527052238375440)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5840520000806375417)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Promocion'
,p_static_id=>'initialize-form-promocion'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5840527052238375440
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840527404601375441)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5840520000806375417)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Promocion'
,p_static_id=>'process-form-promocion'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840527404601375441
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085939Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Soporte'
,p_alias=>'SOPORTE'
,p_step_title=>'Soporte'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.<p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261212085939Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212093146Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840540623985375608)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5840471283378374049)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085940Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840535652118375482)
,p_plug_name=>'Ticket Soporte'
,p_static_id=>'soporte'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'TICKET_SOPORTE'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212093146Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5840535745821375482)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5840535745821375482
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212093146Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840538769968375594)
,p_db_column_name=>'ASUNTO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Asunto'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840539167366375597)
,p_db_column_name=>'ESTADO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840539520476375599)
,p_db_column_name=>'FECHA_APERTURA'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Fecha Apertura'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840538366971375591)
,p_db_column_name=>'ID_ADMIN_ATIENDE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Atendido por'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(5839791110892846858)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212093146Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840537934712375587)
,p_db_column_name=>'ID_PEDIDO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'No. Pedido.'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212093146Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840537594471375582)
,p_db_column_name=>'ID_TICKET'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Id Ticket'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5840630152175377296)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_PEDIDO:ID_ADMIN_ATIENDE:ASUNTO:ESTADO:FECHA_APERTURA'
,p_sort_column_1=>'ID_PEDIDO'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840539934724375602)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840535652118375482)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:RR::'
,p_icon_css_classes=>'fa-undo-alt'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085940Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Marca Sucursales'
,p_alias=>'MARCA-SUCURSALES'
,p_step_title=>'Marca Sucursales'
,p_allow_duplicate_submissions=>'N'
,p_reload_on_submit=>'A'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'ON'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Scroll Results Only in Side Column */',
'.t-Body-side {',
'    display: flex;',
'    flex-direction: column;',
'    overflow: hidden;',
'}',
'.search-results {',
'    flex: 1;',
'    overflow: auto;',
'}',
'/* Format Search Region */',
'.search-region {',
'    border-bottom: 1px solid rgba(0,0,0,.1);',
'    flex-shrink: 0;',
'}'))
,p_step_template=>2528119710305719084
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This report page displays primary records in a selector on the side of the page. ',
'  Select a record to see the master record and any detail records defined.<br> ',
'  Click the edit icon ( <span class="fa fa-pencil-square-o" aria-hidden="true"></span> ) to edit the master record.',
'  For detail records, click the pencil, at the beginning of each row, to edit that record.</p>',
'<p>To limit the data displayed in the selector enter a search term into the search dialog.</p>',
'',
'<p>To add a new master record click <strong>Create</strong> at the top of the page.',
'  For detail records, click the plus icon ( + ) at the top of the detail region to add a detail record.</p>',
'',
'<p>Click <strong>Reset</strong> at the top of the page to reset the page back to the default settings, removing any search term previously defined.</p>'))
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212092029Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5840542016631375614)
,p_name=>'Marca'
,p_static_id=>'marca'
,p_template=>4073835273271169698
,p_display_sequence=>10
,p_region_css_classes=>'js-master-region'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'TABLE'
,p_query_table=>'MARCA'
,p_query_where=>'"ID_MARCA" = :P9_ID_MARCA'
,p_include_rowid_column=>false
,p_display_when_condition=>'P9_ID_MARCA'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2101991776017792140
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No Record Selected'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>500
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085943Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840558369772375931)
,p_query_column_id=>1
,p_column_alias=>'ID_MARCA'
,p_column_display_sequence=>1
,p_column_heading=>'<span class="u-VisuallyHidden">Edit</span>'
,p_hidden_column=>'Y'
,p_display_when_cond_type=>'EXISTS'
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 from "MARCA"',
'where "ID_MARCA" is not null',
'and "ID_MARCA" = :P9_ID_MARCA'))
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840558779494375933)
,p_query_column_id=>2
,p_column_alias=>'NOMBRE'
,p_column_display_sequence=>2
,p_column_heading=>'Nombre'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_display_when_cond_type=>'EXISTS'
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 from "MARCA"',
'where "NOMBRE" is not null',
'and "ID_MARCA" = :P9_ID_MARCA'))
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840559541573375935)
,p_query_column_id=>4
,p_column_alias=>'RFC'
,p_column_display_sequence=>4
,p_column_heading=>'Rfc'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_display_when_cond_type=>'EXISTS'
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 from "MARCA"',
'where "RFC" is not null',
'and "ID_MARCA" = :P9_ID_MARCA'))
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840559126230375934)
,p_query_column_id=>3
,p_column_alias=>'TIPO_COCINA'
,p_column_display_sequence=>3
,p_column_heading=>'Tipo Cocina'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_display_when_cond_type=>'EXISTS'
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 from "MARCA"',
'where "TIPO_COCINA" is not null',
'and "ID_MARCA" = :P9_ID_MARCA'))
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840551133416375757)
,p_plug_name=>'Marca Sucursales'
,p_static_id=>'marca-sucursales'
,p_region_template_options=>'#DEFAULT#:t-HeroRegion--hideIcon'
,p_plug_template=>2675494171183407654
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5840553199589375768)
,p_name=>'Master Records'
,p_static_id=>'master-records'
,p_template=>3372714138756020509
,p_display_sequence=>20
,p_region_css_classes=>'search-results'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'t-MediaList--showDesc:t-MediaList--stack'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select "ID_MARCA",',
'    null LINK_CLASS,',
'    apex_page.get_url(p_items => ''P9_ID_MARCA'', p_values => "ID_MARCA") LINK,',
'    null ICON_CLASS,',
'    null LINK_ATTR,',
'    null ICON_COLOR_CLASS,',
'    case when coalesce(:P9_ID_MARCA,''0'') = "ID_MARCA"',
'      then ''is-active'' ',
'      else '' ''',
'    end LIST_CLASS,',
'    (substr("NOMBRE", 1, 50)||( case when length("NOMBRE") > 50 then ''...'' else '''' end )) LIST_TITLE,',
'    (substr("TIPO_COCINA", 1, 50)||( case when length("TIPO_COCINA") > 50 then ''...'' else '''' end )) LIST_TEXT,',
'    null LIST_BADGE',
'from "MARCA" x',
'where (:P9_SEARCH is null',
'        or upper(x."NOMBRE") like ''%''||upper(:P9_SEARCH)||''%''',
'        or upper(x."TIPO_COCINA") like ''%''||upper(:P9_SEARCH)||''%''',
'    )',
'order by "NOMBRE"'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P9_SEARCH'
,p_lazy_loading=>false
,p_query_row_template=>2095080600153409441
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'<div class="u-tC">No data found.</div>'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840555027552375797)
,p_query_column_id=>4
,p_column_alias=>'ICON_CLASS'
,p_column_display_sequence=>4
,p_column_heading=>'Icon Class'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840555855389375800)
,p_query_column_id=>6
,p_column_alias=>'ICON_COLOR_CLASS'
,p_column_display_sequence=>6
,p_column_heading=>'Icon Color Class'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840553826266375783)
,p_query_column_id=>1
,p_column_alias=>'ID_MARCA'
,p_column_display_sequence=>1
,p_column_heading=>'Id Marca'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840554659109375795)
,p_query_column_id=>3
,p_column_alias=>'LINK'
,p_column_display_sequence=>3
,p_column_heading=>'Link'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840555485381375798)
,p_query_column_id=>5
,p_column_alias=>'LINK_ATTR'
,p_column_display_sequence=>5
,p_column_heading=>'Link Attr'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840554225851375792)
,p_query_column_id=>2
,p_column_alias=>'LINK_CLASS'
,p_column_display_sequence=>2
,p_column_heading=>'Link Class'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840557489305375807)
,p_query_column_id=>10
,p_column_alias=>'LIST_BADGE'
,p_column_display_sequence=>10
,p_column_heading=>'List Badge'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840556202176375802)
,p_query_column_id=>7
,p_column_alias=>'LIST_CLASS'
,p_column_display_sequence=>7
,p_column_heading=>'List Class'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840557003421375805)
,p_query_column_id=>9
,p_column_alias=>'LIST_TEXT'
,p_column_display_sequence=>9
,p_column_heading=>'List Text'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840556620005375804)
,p_query_column_id=>8
,p_column_alias=>'LIST_TITLE'
,p_column_display_sequence=>8
,p_column_heading=>'List Title'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840575622208376099)
,p_plug_name=>'No Record Selected'
,p_static_id=>'no-record-selected'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>'No Record Selected'
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P9_ID_MARCA'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840561751861375947)
,p_plug_name=>'Region Display Selector'
,p_static_id=>'region-display-selector'
,p_region_css_classes=>'js-detail-rds'
,p_region_template_options=>'#DEFAULT#:margin-bottom-md'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_DISPLAY_SELECTOR'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P9_ID_MARCA'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_region_icons', 'N',
  'include_show_all', 'Y',
  'rds_mode', 'STANDARD',
  'remember_selection', 'NO')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085944Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085944Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840552372683375762)
,p_plug_name=>'Search'
,p_static_id=>'search'
,p_region_css_classes=>'search-region padding-md'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5840562190760375948)
,p_name=>'Sucursal'
,p_static_id=>'sucursal'
,p_template=>4073835273271169698
,p_display_sequence=>30
,p_region_css_classes=>'js-detail-region'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#t-Report--stretch:#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'TABLE'
,p_query_table=>'SUCURSAL'
,p_query_where=>'"ID_MARCA" = :P9_ID_MARCA'
,p_include_rowid_column=>false
,p_display_when_condition=>'P9_ID_MARCA'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_num_rows=>100
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>5000
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212092029Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840564474984376057)
,p_query_column_id=>5
,p_column_alias=>'CIUDAD'
,p_column_display_sequence=>5
,p_column_heading=>'Ciudad'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840564035064376055)
,p_query_column_id=>4
,p_column_alias=>'DIRECCION'
,p_column_display_sequence=>4
,p_column_heading=>'Direccion'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840563666394376054)
,p_query_column_id=>3
,p_column_alias=>'ID_ADMIN_RESPONSABLE'
,p_column_display_sequence=>3
,p_column_heading=>'Administrador'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_display_as=>'TEXT_FROM_LOV_ESC'
,p_named_lov=>wwv_flow_imp.id(5839791110892846858)
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212092029Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840563291240376052)
,p_query_column_id=>2
,p_column_alias=>'ID_MARCA'
,p_column_display_sequence=>2
,p_column_heading=>'Id Marca'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5840562820324376050)
,p_query_column_id=>1
,p_column_alias=>'ID_SUCURSAL'
,p_column_display_sequence=>1
,p_column_heading=>'<span class="u-VisuallyHidden">Edit</span>'
,p_column_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:RP:P11_ID_SUCURSAL:#ID_SUCURSAL#'
,p_column_linktext=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_hidden_column=>'Y'
,p_report_column_width=>32
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840551911259375761)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840551133416375757)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:RP,10::'
,p_icon_css_classes=>'fa-plus'
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840576037723376100)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840542016631375614)
,p_button_name=>'EDIT'
,p_static_id=>'edit'
,p_button_static_id=>'edit_master_btn'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Edit'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:RP,10:P10_ID_MARCA:&P9_ID_MARCA.'
,p_icon_css_classes=>'fa-pencil-square-o'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840565453367376063)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840562190760375948)
,p_button_name=>'POP_SUCURSAL'
,p_static_id=>'pop-sucursal'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2350584059425431644
,p_button_image_alt=>'Add Sucursal'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:RP,11:P11_ID_MARCA:&P9_ID_MARCA.'
,p_icon_css_classes=>'fa-plus'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840551524096375759)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840551133416375757)
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft:t-Button--gapRight'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&APP_SESSION.:RESET:&DEBUG.:RP,9::'
,p_icon_css_classes=>'fa-undo-alt'
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840561496707375946)
,p_name=>'P9_ID_MARCA'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5840542016631375614)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085944Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085944Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840552879993375767)
,p_name=>'P9_SEARCH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840552372683375762)
,p_prompt=>'Search'
,p_placeholder=>'Search...'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large:t-Form-fieldContainer--postTextBlock'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5840562231427375949)
,p_name=>'Dialog Closed'
,p_static_id=>'dialog-closed'
,p_event_sequence=>40
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5840562190760375948)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5840566171846376065)
,p_event_id=>wwv_flow_imp.id(5840562231427375949)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5840562190760375948)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5840576437036376101)
,p_name=>'Dialog Closed'
,p_static_id=>'dialog-closed-2'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5840542016631375614)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5840576912416376102)
,p_event_id=>wwv_flow_imp.id(5840576437036376101)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5840542016631375614)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5840576509243376101)
,p_name=>'Perform Search'
,p_static_id=>'perform-search'
,p_event_sequence=>150
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P9_SEARCH'
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'this.browserEvent.which === apex.jQuery.ui.keyCode.ENTER'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'keypress'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5840578273312376108)
,p_event_id=>wwv_flow_imp.id(5840576509243376101)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-cancel-event'
,p_action=>'NATIVE_CANCEL_EVENT'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5840577753187376106)
,p_event_id=>wwv_flow_imp.id(5840576509243376101)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5840553199589375768)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Marca'
,p_alias=>'MARCA'
,p_page_mode=>'MODAL'
,p_step_title=>'Marca'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1662662927374504442
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261212085940Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840545644574375733)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085941Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840542518969375720)
,p_plug_name=>'Marca'
,p_static_id=>'marca'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'MARCA'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085957Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840546001576375734)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840545644574375733)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085941Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5840546597656375736)
,p_button_id=>wwv_flow_imp.id(5840546001576375734)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085941Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840547855380375740)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5840545644574375733)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P10_ID_MARCA'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840547072479375737)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840545644574375733)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10_ID_MARCA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840547434998375739)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5840545644574375733)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P10_ID_MARCA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085941Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(5840549571826375747)
,p_branch_name=>'Redirect to new'
,p_branch_action=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:RP:P9_ID_MARCA:&P10_ID_MARCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(5840547855380375740)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(5840549995920375748)
,p_branch_action=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840542877282375721)
,p_name=>'P10_ID_MARCA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_item_source_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_prompt=>'Id Marca'
,p_source=>'ID_MARCA'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1610598484065263269
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840543205401375725)
,p_name=>'P10_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_item_source_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840544048222375728)
,p_name=>'P10_RFC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_item_source_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_prompt=>'Rfc'
,p_source=>'RFC'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840543604239375727)
,p_name=>'P10_TIPO_COCINA'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_item_source_plug_id=>wwv_flow_imp.id(5840542518969375720)
,p_prompt=>'Tipo Cocina'
,p_source=>'TIPO_COCINA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085941Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840548269109375741)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5840542518969375720)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Marca'
,p_static_id=>'initialize-form-marca'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5840548269109375741
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840548618356375744)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5840542518969375720)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Marca'
,p_static_id=>'process-form-marca'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840548618356375744
,p_created_on=>wwv_flow_imp.dz('20261212085942Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085942Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Sucursal'
,p_alias=>'SUCURSAL'
,p_page_mode=>'MODAL'
,p_step_title=>'Sucursal'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1662662927374504442
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212092325Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840570884381376083)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840566945468376069)
,p_plug_name=>'Sucursal'
,p_static_id=>'sucursal'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SUCURSAL'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840571262637376084)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840570884381376083)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5840571707009376085)
,p_button_id=>wwv_flow_imp.id(5840571262637376084)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840573007532376089)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5840570884381376083)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_ID_SUCURSAL'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840572254430376086)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840570884381376083)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P11_ID_SUCURSAL'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840572642310376088)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5840570884381376083)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_ID_SUCURSAL'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(5840574745182376094)
,p_branch_action=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840568967618376077)
,p_name=>'P11_CIUDAD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_item_source_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_prompt=>'Ciudad'
,p_source=>'CIUDAD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840568533383376075)
,p_name=>'P11_DIRECCION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_item_source_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_prompt=>'Direccion'
,p_source=>'DIRECCION'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840568104604376074)
,p_name=>'P11_ID_ADMIN_RESPONSABLE'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_item_source_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_prompt=>'Administrador'
,p_source=>'ID_ADMIN_RESPONSABLE'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_ADMINS'
,p_lov_display_null=>'YES'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212092325Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840567795840376072)
,p_name=>'P11_ID_MARCA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_item_source_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_prompt=>'Id Marca'
,p_source=>'ID_MARCA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'MARCA.NOMBRE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840567334247376071)
,p_name=>'P11_ID_SUCURSAL'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_item_source_plug_id=>wwv_flow_imp.id(5840566945468376069)
,p_prompt=>'Id Sucursal'
,p_source=>'ID_SUCURSAL'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1610598484065263269
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840573439073376090)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5840566945468376069)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Sucursal'
,p_static_id=>'initialize-form-sucursal'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5840573439073376090
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840573880956376091)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5840566945468376069)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Sucursal'
,p_static_id=>'process-form-sucursal'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840573880956376091
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Pedidos y detalles'
,p_alias=>'PEDIDOS-Y-DETALLES'
,p_step_title=>'Pedidos y detalles'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212092637Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840579620017376116)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noPadding:t-ButtonRegion--noUI'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840591624521377078)
,p_plug_name=>'Detalle Pedidoes'
,p_static_id=>'detalle-pedido'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DETALLE_PEDIDO'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_master_region_id=>wwv_flow_imp.id(5840580443658376119)
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261212085955Z')
,p_updated_on=>wwv_flow_imp.dz('20261212092637Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840593419921377089)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261212085955Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840592976380377085)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261212085955Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840597495943377104)
,p_name=>'CANTIDAD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CANTIDAD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Cantidad'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840594419357377093)
,p_name=>'ID_PEDIDO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_PEDIDO'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Id Pedido'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_parent_column_id=>wwv_flow_imp.id(5840583277979376151)
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840599432502377113)
,p_name=>'NOTAS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NOTAS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Notas'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840595474080377097)
,p_name=>'NUM_LINEA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NUM_LINEA'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Num Linea'
,p_display_sequence=>40
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840598428419377108)
,p_name=>'PRECIO_UNITARIO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PRECIO_UNITARIO'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Precio Unitario'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840596447445377101)
,p_name=>'PRODUCTO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_PRODUCTO'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Id Producto'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(5839789046508836929)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212092637Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(5840591728416377078)
,p_internal_uid=>5840591728416377078
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SET'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_toolbar_buttons=>'SEARCH_COLUMN:SEARCH_FIELD:ACTIONS_MENU:RESET'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(5840592424901377083)
,p_interactive_grid_id=>wwv_flow_imp.id(5840591728416377078)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_rows_per_page=>10
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085956Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(5840592585593377083)
,p_report_id=>wwv_flow_imp.id(5840592424901377083)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840593960025377092)
,p_view_id=>wwv_flow_imp.id(5840592585593377083)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(5840593419921377089)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840594950881377095)
,p_view_id=>wwv_flow_imp.id(5840592585593377083)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(5840594419357377093)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840595912768377099)
,p_view_id=>wwv_flow_imp.id(5840592585593377083)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(5840595474080377097)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840596959257377103)
,p_view_id=>wwv_flow_imp.id(5840592585593377083)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(5840596447445377101)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840597910206377107)
,p_view_id=>wwv_flow_imp.id(5840592585593377083)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(5840597495943377104)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840598938626377111)
,p_view_id=>wwv_flow_imp.id(5840592585593377083)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(5840598428419377108)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840599946717377116)
,p_view_id=>wwv_flow_imp.id(5840592585593377083)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(5840599432502377113)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840580443658376119)
,p_plug_name=>'Pedidoes'
,p_static_id=>'pedido'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PEDIDO'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212092636Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840582289823376143)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261212085946Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840581852029376136)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261212085946Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840584200241376156)
,p_name=>'CLIENTE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_CLIENTE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Id Cliente'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(5840687656103427818)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212092636Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840589289253376177)
,p_name=>'COSTO_ENVIO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COSTO_ENVIO'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Costo Envio'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>90
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840586295380376164)
,p_name=>'DIRECCION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_DIRECCION'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Id Direccion'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(5839790493384845089)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212092636Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840588287689376173)
,p_name=>'FECHA_HORA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FECHA_HORA'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Fecha Hora'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840583277979376151)
,p_name=>'ID_PEDIDO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_PEDIDO'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Id Pedido'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840585280371376160)
,p_name=>'SUCURSAL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_SUCURSAL'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Id Sucursal'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(5839789686865839925)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212092636Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840587241523376168)
,p_name=>'TIPO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TIPO'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Tipo'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(5840590275061376180)
,p_name=>'TOTAL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TOTAL'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Total'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(5840580595024376120)
,p_internal_uid=>5840580595024376120
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SET'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_toolbar_buttons=>'SEARCH_COLUMN:SEARCH_FIELD:ACTIONS_MENU:RESET'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261212085955Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(5840581391829376129)
,p_interactive_grid_id=>wwv_flow_imp.id(5840580595024376120)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_rows_per_page=>10
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261212085955Z')
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(5840581497428376131)
,p_report_id=>wwv_flow_imp.id(5840581391829376129)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840582749296376149)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(5840582289823376143)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840583723694376154)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(5840583277979376151)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840584798283376159)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(5840584200241376156)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840585738965376163)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(5840585280371376160)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840586705527376167)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(5840586295380376164)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840587735170376171)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(5840587241523376168)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840588771112376175)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(5840588287689376173)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840589708992376179)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(5840589289253376177)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(5840590794532376183)
,p_view_id=>wwv_flow_imp.id(5840581497428376131)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(5840590275061376180)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840580005206376118)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840579620017376116)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Save'
,p_button_position=>'EDIT'
,p_created_on=>wwv_flow_imp.dz('20261212085945Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085945Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840600446525377118)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5840591624521377078)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'DETALLE_PEDIDO - Save Interactive Grid Data'
,p_static_id=>'detalle-pedido-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(5840580005206376118)
,p_internal_uid=>5840600446525377118
,p_created_on=>wwv_flow_imp.dz('20261212085955Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085955Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840591233487376185)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5840580443658376119)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'PEDIDO - Save Interactive Grid Data'
,p_static_id=>'pedido-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(5840580005206376118)
,p_internal_uid=>5840591233487376185
,p_created_on=>wwv_flow_imp.dz('20261212085946Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085946Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'Repartidores'
,p_alias=>'REPARTIDORES'
,p_step_title=>'Repartidores'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261212095147Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212095312Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5839875052228102892)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5840471283378374049)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261212095148Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095148Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5839875783784103111)
,p_plug_name=>'Repartidores'
,p_static_id=>'repartidores'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'VW_DESEMPENO_REPARTIDORES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095312Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5839875845643103111)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5839875845643103111
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095312Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839882667871103384)
,p_db_column_name=>'CALIFICACION_PROM'
,p_display_order=>15
,p_column_identifier=>'O'
,p_column_label=>'Calificacion Prom'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839880217174103366)
,p_db_column_name=>'DISTANCIA_TOTAL_KM'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Distancia Total Km'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839879840558103363)
,p_db_column_name=>'ENTREGAS_COMPLETADAS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Entregas Completadas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839878697475103355)
,p_db_column_name=>'ESTADO_OPERATIVO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Estado Operativo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839877008538103343)
,p_db_column_name=>'ID_REPARTIDOR'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Repartidor'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839878200517103352)
,p_db_column_name=>'NUM_LICENCIA'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Num Licencia'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839881014635103373)
,p_db_column_name=>'NUM_PROPINAS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Num Propinas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839882201561103381)
,p_db_column_name=>'NUM_RESENAS'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Num Resenas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839879083218103357)
,p_db_column_name=>'PLACA_VEHICULO_ACTUAL'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Placa Vehiculo Actual'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839880630984103369)
,p_db_column_name=>'PROMEDIO_MINUTOS_ENTREGA'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Promedio Minutos Entrega'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839881881799103378)
,p_db_column_name=>'PROPINA_PROMEDIO'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Propina Promedio'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839877467360103347)
,p_db_column_name=>'REPARTIDOR'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Repartidor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839877825114103350)
,p_db_column_name=>'TELEFONO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Telefono'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839879499693103360)
,p_db_column_name=>'TOTAL_ENTREGAS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Total Entregas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5839881488323103376)
,p_db_column_name=>'TOTAL_PROPINAS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Total Propinas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095152Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095152Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5840855081800696769)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_REPARTIDOR:REPARTIDOR:TELEFONO:NUM_LICENCIA:ESTADO_OPERATIVO:PLACA_VEHICULO_ACTUAL:TOTAL_ENTREGAS:ENTREGAS_COMPLETADAS:DISTANCIA_TOTAL_KM:PROMEDIO_MINUTOS_ENTREGA:NUM_PROPINAS:TOTAL_PROPINAS:PROPINA_PROMEDIO:NUM_RESENAS:CALIFICACION_PROM'
,p_created_on=>wwv_flow_imp.dz('20261212095312Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095312Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_00015
begin
wwv_flow_imp_page.create_page(
 p_id=>15
,p_name=>unistr('Rese\00F1as')
,p_alias=>unistr('RESE\00D1AS')
,p_step_title=>unistr('Rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261212095248Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212095308Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840849263969694369)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5840471283378374049)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261212095248Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095248Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840850076325694597)
,p_plug_name=>unistr('Rese\00F1as')
,p_static_id=>unistr('rese\00F1as')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'VW_RESENAS_CONSOLIDADAS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095308Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5840850110631694597)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5840850110631694597
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095308Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840853786127694811)
,p_db_column_name=>'CALIFICACION'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Calificacion'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840853358365694808)
,p_db_column_name=>'CLIENTE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Cliente'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840854120982694814)
,p_db_column_name=>'COMENTARIO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Comentario'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840854578459694817)
,p_db_column_name=>'FECHA_PEDIDO'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Fecha Pedido'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840852534027694802)
,p_db_column_name=>'ID_ENTIDAD'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Id Entidad'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840852141121694799)
,p_db_column_name=>'ID_PEDIDO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Id Pedido'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840851756228694797)
,p_db_column_name=>'ID_RESENA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Id Resena'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840852955557694805)
,p_db_column_name=>'NOMBRE_ENTIDAD'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Nombre Entidad'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5840851314037694792)
,p_db_column_name=>'TIPO_RESENA'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Tipo Resena'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261212095252Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095252Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5839886817729110906)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'TIPO_RESENA:ID_RESENA:ID_PEDIDO:ID_ENTIDAD:NOMBRE_ENTIDAD:CLIENTE:CALIFICACION:COMENTARIO:FECHA_PEDIDO'
,p_created_on=>wwv_flow_imp.dz('20261212095308Z')
,p_updated_on=>wwv_flow_imp.dz('20261212095308Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Domigo - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2102634289808461002
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840482617520374201)
,p_plug_name=>'Domigo'
,p_static_id=>'domigo'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2675634334296186762
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840484218261374216)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5840482617520374201)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840483549982374209)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5840482617520374201)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840483925463374213)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5840482617520374201)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840483115695374206)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840482617520374201)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840488348552374232)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840488348552374232
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840487960533374231)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>5840487960533374231
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840484677268374219)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840484677268374219
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5840485620496374225)
,p_page_process_id=>wwv_flow_imp.id(5840484677268374219)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5840486154845374226)
,p_page_process_id=>wwv_flow_imp.id(5840484677268374219)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5840485119393374222)
,p_page_process_id=>wwv_flow_imp.id(5840484677268374219)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840486571109374227)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5840486571109374227
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5840487521554374230)
,p_page_process_id=>wwv_flow_imp.id(5840486571109374227)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5840487065041374228)
,p_page_process_id=>wwv_flow_imp.id(5840486571109374227)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261212085926Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085926Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_10000
begin
wwv_flow_imp_page.create_page(
 p_id=>10000
,p_name=>'Administration'
,p_alias=>'ADMINISTRATION'
,p_step_title=>'Administration'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5840476788990374154)
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5840476442520374149)
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>The administration page allows application owners (Administrators) to configure the application and maintain common data used across the application.',
'By selecting one of the available settings, administrators can potentially change how the application is displayed and/or features available to the end users.</p>',
'<p>Access to this page should be limited to Administrators only.</p>'))
,p_page_component_map=>'06'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840668902165377499)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5840471283378374049)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840670517393377505)
,p_plug_name=>'Column 1'
,p_static_id=>'column-1'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3372714138756020509
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840670931272377507)
,p_plug_name=>'User Interface'
,p_static_id=>'user-interface'
,p_parent_plug_id=>wwv_flow_imp.id(5840670517393377505)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(5840669743983377501)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2069471208528591807
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(5840475777585374142)
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'Application Appearance'
,p_alias=>'APPLICATION-APPEARANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Appearance'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5840476788990374154)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5840476442520374149)
,p_required_patch=>wwv_flow_imp.id(5840475777585374142)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the default color scheme used to display the application.</p>',
'<p>If <strong>Allow End Users to choose Theme Style</strong> is checked, then each end user can select from the available theme styles by clicking the <em>Customize</em> link in the bottom left corner of the Home page.</p>'))
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840657562509377419)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840657607747377419)
,p_plug_name=>'Configure Appearance'
,p_static_id=>'configure-appearance'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840658607898377424)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5840657562509377419)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5840659132571377426)
,p_button_id=>wwv_flow_imp.id(5840658607898377424)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5840659626040377427)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5840657562509377419)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(5840660167483377429)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261212085958Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085958Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840660463990377429)
,p_name=>'P10010_DESKTOP_THEME_STYLE_ID'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840657607747377419)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Desktop Theme Style'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.theme_style_id',
'from apex_application_theme_styles s,',
'    apex_application_themes t',
'where s.application_id = t.application_id',
'    and s.theme_number = t.theme_number',
'    and s.application_id = :app_id',
'    and s.is_current = ''Yes'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DESKTOP THEME STYLES'
,p_cHeight=>1
,p_grid_label_column_span=>3
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select null',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = t.application_id',
'   and s.theme_number   = t.theme_number',
'   and s.application_id = :app_id'))
,p_display_when_type=>'EXISTS'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_restricted_characters=>'WEB_SAFE'
,p_inline_help_text=>'The default Theme Style applies to all users.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840661055517377459)
,p_name=>'P10010_END_USER_STYLE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5840657607747377419)
,p_use_cache_before_default=>'NO'
,p_prompt=>'End User Theme Preference'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select a.theme_style_by_user_pref',
'  from apex_applications a',
' where a.application_id  = :app_id'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'USER_THEME_PREFERENCE'
,p_grid_label_column_span=>0
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'If checked, end users may choose their own Theme Style using the Customize link.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840662564927377466)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save End User Style Preference'
,p_static_id=>'save-end-user-style-preference'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_enabled boolean := case when :P10010_END_USER_STYLE = ''Yes'' then true else false end;',
'begin',
'    for l_theme in ( select theme_number',
'                       from apex_applications',
'                      where application_id  = :APP_ID )',
'    loop',
'        if l_enabled then',
'            apex_theme.enable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'        else',
'            apex_theme.disable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'            apex_theme.clear_all_users_style(:APP_ID);',
'        end if;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>5840662564927377466
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5840662116851377464)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save Theme Style'
,p_static_id=>'save-theme-style'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10010_DESKTOP_THEME_STYLE_ID is not null then',
'    for l_theme in (select theme_number',
'                      from apex_application_themes',
'                     where application_id = :app_id',
'                       and is_current     = ''Yes'')',
'    loop',
'        apex_util.set_current_theme_style (',
'            p_theme_number   => l_theme.theme_number,',
'            p_theme_style_id => :P10010_DESKTOP_THEME_STYLE_ID',
'            );',
'    end loop;',
'end if;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>5840662116851377464
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_10020
begin
wwv_flow_imp_page.create_page(
 p_id=>10020
,p_name=>'About'
,p_alias=>'ABOUT'
,p_step_title=>'About'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5840476788990374154)
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(5840475632134374142)
,p_protection_level=>'C'
,p_help_text=>'All application help text can be accessed from this page. The links in the "Documentation" region give a much more in-depth explanation of the application''s features and functionality.'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840663470231377471)
,p_plug_name=>'About Page'
,p_static_id=>'about-page'
,p_region_template_options=>'#DEFAULT#:t-ContentBlock--padded:t-ContentBlock--h1:t-ContentBlock--lightBG'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2323592004483952560
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'Text about this application can be placed here.'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/pages/page_10021
begin
wwv_flow_imp_page.create_page(
 p_id=>10021
,p_name=>'Help'
,p_alias=>'HELP'
,p_page_mode=>'MODAL'
,p_step_title=>'Help'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(5840475632134374142)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_last_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5840664129447377473)
,p_plug_name=>'Search Dialog'
,p_static_id=>'search-dialog'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for l_page in ( select page_title,',
'                       help_text',
'                  from apex_application_pages',
'                 where application_id = :APP_ID',
'                   and page_id = :P10021_PAGE_ID )',
'loop',
'    if l_page.help_text is null then',
'        return ''No help is available for this page.'';',
'    else',
'        return case when substr(l_page.help_text, 1, 3) != ''<p>'' then ''<p>'' end ||',
'               apex_application.do_substitutions(l_page.help_text) ||',
'               case when substr(trim(l_page.help_text), -4) != ''</p>'' then ''</p>'' end;',
'    end if;',
'end loop;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5840664531375377475)
,p_name=>'P10021_PAGE_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5840664129447377473)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261212085959Z')
,p_updated_on=>wwv_flow_imp.dz('20261212085959Z')
,p_created_by=>'MX_A427_PLSQL_S23'
,p_updated_by=>'MX_A427_PLSQL_S23'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
