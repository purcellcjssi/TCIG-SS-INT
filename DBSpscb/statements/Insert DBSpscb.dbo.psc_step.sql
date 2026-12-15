USE DBSpscb;
GO

BEGIN

  DECLARE @v_psc_last_updt_date DateTime = GETDATE();
  DECLARE @v_psc_last_comp_date DateTime = '19000101';

  DELETE FROM dbo.psc_step
  WHERE (psc_userid ='DBS')
    AND (psc_batchname ='GHR');


  INSERT [dbo].[psc_step]
  (
    [psc_userid]
  , [psc_batchname]
  , [psc_qualifier]
  , [psc_stepname]
  , [psc_step_number]
  , [psc_prev_step]
  , [psc_next_step]
  , [psc_ignore_step_sw]
  , [psc_dbs_prog_sw]
  , [psc_unique_id]
  , [psc_class]
  , [psc_priority]
  , [psc_condx_test]
  , [psc_condx_test_code]
  , [psc_condx_next_step]
  , [psc_last_updt_date]
  , [psc_last_comp_date]
  , [psc_last_comp_rc]
  , [psc_pgm_name]
  , [psc_pgm_parms]
  , [chgstamp]
  )
  VALUES
    (N'DBS', N'GHR', N'BANK INTERFACE'          , N'AUDIT'   , 5, N'S03'     , N'REPORT'  , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Start A Job'             , N'DBS GHR EXTRACT_BANK_DATA'  , 0)
  , (N'DBS', N'GHR', N'BANK INTERFACE'          , N'HCM'     , 1, N''        , N'S00'     , 1, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'INTEBANK'                , N''                           , 0)
  , (N'DBS', N'GHR', N'BANK INTERFACE'          , N'REPORT'  , 6, N'AUDIT'   , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_BANK_VERIFICATION_RPT'  , 0)
  , (N'DBS', N'GHR', N'BANK INTERFACE'          , N'S00'     , 2, N'HCM'     , N'S01'     , 1, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'UPDBANK'                 , N''                           , 0)
  , (N'DBS', N'GHR', N'BANK INTERFACE'          , N'S01'     , 3, N'S00'     , N'S03'     , 1, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Bulk Copy'               , N'GHR_BANKINFO_EVENTS'        , 0)
  , (N'DBS', N'GHR', N'BANK INTERFACE'          , N'S03'     , 4, N'S01'     , N'AUDIT'   , 1, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_BANKINFO_EVENTS'        , 0)
  , (N'DBS', N'GHR', N'EVENT'                   , N'EVENT'   , 1, N''        , N''        , 0, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'EVENT'                   , N''                           , 0)
  , (N'DBS', N'GHR', N'EVENT2'                  , N'EVENT'   , 1, N''        , N''        , 0, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'EVENT2'                  , N''                           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_BANK_DATA'       , N'AUDIT'   , 2, N'EXTRACT' , N''        , 0, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'AUDITBNK'                , N''                           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_BANK_DATA'       , N'EXTRACT' , 1, N''        , N'AUDIT'   , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_BANK_CURRENT_DATA'      , 0)
  , (N'DBS', N'GHR', N'EXTRACT_DATA'            , N'AUDIT'   , 4, N'SAVEXTV' , N'SENDAUDT', 0, 0, 0, N'NTCLASS', 50, N'2', 0, N'STOP'  , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'AUDITRPT'                , N''                           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_DATA'            , N'EXTRACT' , 2, N'SSVENUS' , N'SAVEXTV' , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'STOP'  , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_CURRENT_DATA'           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_DATA'            , N'SAVEXTV' , 3, N'EXTRACT' , N'AUDIT'   , 0, 0, 0, N'NTCLASS', 50, N'2', 0, N'STOP'  , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'SAVEXTV'                 , N''                           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_DATA'            , N'SENDAUDT', 5, N'AUDIT'   , N'STOP'    , 0, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'SENDAUDIT'               , N''                           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_DATA'            , N'SSVENUS' , 1, N''        , N'EXTRACT' , 0, 0, 0, N'NTCLASS', 50, N'2', 0, N'STOP'  , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'SSVENUS'                 , N''                           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_DATA'            , N'STOP'    , 6, N'SENDAUDT', N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'STOP'                    , N''                           , 0)
  , (N'DBS', N'GHR', N'EXTRACT_PE_DATA'         , N'EXTRACT' , 1, N''        , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_CURR_PE_DATA'           , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'END'     , 8, N'SNDRPT'  , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'STOP'                    , N''                           , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'HCM'     , 1, N''        , N'S00'     , 1, 0, 0, N'NTCLASS', 50, N'2', 0, N'S02'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'INTERFACE'               , N''                           , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'REPORT'  , 6, N'S03'     , N'SNDRPT'  , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_VERIFICATION_RPT_CSV'   , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'S00'     , 2, N'HCM'     , N'S01'     , 1, 0, 0, N'NTCLASS', 50, N'2', 0, N'S02'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'UPLOAD'                  , N''                           , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'S01'     , 3, N'S00'     , N'S02'     , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'S02'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Bulk Copy'               , N'GHR_EMPLOYEE_EVENTS'        , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'S02'     , 4, N'S01'     , N'S03'     , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'REPORT', @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_VAL_GHR_INT_BULKCOPY'   , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'S03'     , 5, N'S02'     , N'REPORT'  , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'REPORT', @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_SEL_EMPLOYEE_EVENTS'    , 0)
  , (N'DBS', N'GHR', N'INTERFACES'              , N'SNDRPT'  , 7, N'REPORT'  , N'END'     , 0, 0, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'REPORT'                  , N''                           , 0)
  , (N'DBS', N'GHR', N'RUN_EVENT'               , N'RUN'     , 1, N''        , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'RUN_EVENT'                  , 0)
  , (N'DBS', N'GHR', N'SRV_TO_SRV_COPY'         , N'FTP'     , 1, N''        , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_SRV_TO_SRV_COPY'        , 0)
  , (N'DBS', N'GHR', N'VERIFCATION_0000'        , N'VER01'   , 1, N''        , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_VERIFICATION_RPT'       , 0)

  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL', N'EXT'     , 1, N''        , N'HDR'     , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_EXTRACT_MANUAL', 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL', N'HDR'     , 2, N'EXT'     , N'EARN'    , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_HDR_EXPORT'    , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL', N'EARN'    , 3, N'HDR'     , N'DEDUC'   , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_EARN_EXPORT'   , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL', N'DEDUC'   , 4, N'EARN'    , N'RENAME'  , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_DEDUC_EXPORT'  , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL', N'RENAME'  , 5, N'DEDUC'   , N'UPLOAD'  , 0, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'RENAMEPAYSLIP'           , N''                           , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL', N'UPLOAD'  , 6, N'RENAME'  , N'END'     , 0, 0, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'UPLOADPAYSLIP'           , N''                           , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_MANUAL', N'END'     , 7, N'UPLOAD'  , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'STOP'                    , N''                           , 0)
  /*
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'EXT'    , 1, N''        , N'HDR'     , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_EXTRACT_BATDISB', 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'HDR'    , 2, N'EXT'     , N'EARN'    , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_HDR_EXPORT'     , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'EARN'   , 3, N'HDR'     , N'DEDUC'   , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_EARN_EXPORT'    , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'DEDUC'  , 4, N'EARN'    , N'RENAME'  , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'Connect Stored Procedure', N'USP_PAY_STMT_DEDUC_EXPORT'   , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'RENAME' , 5, N'DEDUC'   , N'UPLOAD'  , 0, 0, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'RENAMEPAYSLIP'           , N''                            , 0)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'UPLOAD' , 6, N'RENAME'  , N'END'     , 0, 1, 0, N'NTCLASS', 50, N'2', 0, N'END'   , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'UPLOADPAYSLIP'           , N''                            , 1)
  , (N'DBS', N'GHR', N'PAYSLIP_INTERFACE_BATDISB', N'END'    , 7, N'UPLOAD'  , N''        , 0, 1, 0, N'NTCLASS', 50, N'' , 0, N''      , @v_psc_last_updt_date, @v_psc_last_comp_date, 0, N'STOP'                    , N''                            , 0)
  */
END
GO