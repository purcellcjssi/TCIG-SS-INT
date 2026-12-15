USE DBSpscb;
GO

BEGIN

  DECLARE @v_psc_nxt_run_date       datetime        = '19000101';
  DECLARE @v_psc_last_run_date      datetime        = '29991231';
  DECLARE @v_psc_last_updt_date     datetime        = GETDATE();
  DECLARE @v_ppsc_last_comp_date    datetime        = '19000101';
  DECLARE @v_psc_first_run_date     datetime        = '19000101';
  DECLARE @v_psc_distribution_id    varchar(255)    = 'TO:rita.xavier@govt.lc + SMTP:rita.xavier@govt.lc; TO:cdavis@smartsi.com + SMTP:cdavis@smartsi.com; TO:cpurcell@smartsi.com + SMTP:cpurcell@smartsi.com';


  DELETE FROM dbo.psc_batch
  WHERE (psc_userid = 'DBS')
    AND (psc_batchname = 'GHR');



  INSERT [dbo].[psc_batch] (
                              [psc_userid]
                            , [psc_batchname]
                            , [psc_qualifier]
                            , [psc_batchtype]
                            , [psc_description]
                            , [psc_security_profile]
                            , [psc_interval_spec]
                            , [psc_nxt_run_date]
                            , [psc_last_run_date]
                            , [psc_last_updt_date]
                            , [psc_last_comp_date]
                            , [psc_last_comp_rc]
                            , [psc_last_low_rc]
                            , [psc_lang_code]
                            , [psc_lang_code_dialect]
                            , [psc_status]
                            , [psc_first_step]
                            , [psc_last_step]
                            , [psc_distribution_id]
                            , [psc_dist_status]
                            , [psc_dist_condx_test]
                            , [psc_dist_condx_code]
                            , [psc_run_now]
                            , [psc_last_run_now]
                            , [psc_abort_flag]
                            , [psc_del_on_end]
                            , [psc_public]
                            , [psc_read_only]
                            , [psc_event_name]
                            , [psc_first_run_date]
                            , [chgstamp]
                           )
  VALUES
    (N'DBS', N'GHR', N'BANK INTERFACE'           , N'I', N'Interfaces from the cloud HR system'     , N'DBS', N'WTUE,WED,THU,FRI,SAT!20211004#T0300', @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'HCM'    , N'REPORT' , @v_psc_distribution_id, N'A', N'', 0, N'N', N'Y', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'EVENT'                    , N'I', N'Trigger Pay Slipt Event'                 , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'EVENT'  , N'EVENT'  , @v_psc_distribution_id, N'A', N'', 0, N'N', N'N', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'EVENT2'                   , N'I', N'Trigger Interface Event'                 , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'EVENT'  , N'EVENT'  , @v_psc_distribution_id, N'A', N'', 0, N'N', N'' , N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'EXTRACT_BANK_DATA'        , N'I', N'Send Data to HCM for Comparision'        , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'EXTRACT', N'AUDIT'  , @v_psc_distribution_id, N'A', N'', 0, N'N', N'Y', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'EXTRACT_DATA'             , N'A', N'Extract Employee data for HCMComparision', N'DBS', N'DMTF!20250819#T0530'                , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'SSVENUS', N'STOP'   , @v_psc_distribution_id, N'A', N'', 0, N'N', N'N', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'EXTRACT_PE_DATA'          , N'I', N'Extarct PE Current Data'                 , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'EXTRACT', N'EXTRACT', @v_psc_distribution_id, N'A', N'', 0, N'N', N'Y', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'INTERFACES'               , N'I', N'Interfaces from the cloud HR system'     , N'DBS', N'WTUE,WED,THU,FRI,SAT!20211004#T0300', @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'HCM'    , N'END'    , @v_psc_distribution_id, N'A', N'', 0, N'N', N'Y', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'RUN_EVENT'                , N'I', N'Run event every 30 minutes'              , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'RUN'    , N'RUN'    , @v_psc_distribution_id, N'A', N'', 0, N'N', N'N', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'SRV_TO_SRV_COPY'          , N'I', N'Setup the Interface in development'      , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'FTP'    , N'FTP'    , @v_psc_distribution_id, N'A', N'', 0, N'N', N'N', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'VERIFCATION_0000'         , N'I', N'GSP_VERIFICATION_RPT'                    , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'VER01'  , N'VER01'  , @v_psc_distribution_id, N'A', N'', 0, N'N', N'Y', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL' , N'I', N'Pay Slip Interface to the Global HR'     , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'VER01'  , N'VER01'  , @v_psc_distribution_id, N'A', N'', 0, N'N', N'Y', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0)
--, (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'I', N'Pay Slip Interface to the Global HR'     , N'DBS', N''                                   , @v_psc_nxt_run_date, @v_psc_last_run_date, @v_psc_last_updt_date, @v_ppsc_last_comp_date, 0, 0, N'EN', N'', N'', N'VER01'  , N'VER01'  , @v_psc_distribution_id, N'A', N'', 0, N'N', N'Y', N'N', N'N', N'N', N'N', N'', @v_psc_first_run_date, 0);


END
GO
