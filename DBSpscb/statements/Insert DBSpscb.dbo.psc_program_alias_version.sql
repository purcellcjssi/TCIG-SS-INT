USE DBSpscb
GO

BEGIN

  DELETE FROM dbo.psc_program_alias_version
  WHERE (psc_key IN (
                      'AUDITBNK'
                    , 'AUDITRPT'
                    , 'DOWNLOAD'
                    , 'EVENT'
                    , 'EVENT2'
                    , 'INTEBANK'
                    , 'INTERFACE'
                    , 'REPORT'
                    , 'SAVEXTV'
                    , 'SENDAUDIT'
                    , 'SENDFILE'
                    , 'UPDBANK'
                    , 'UPLOAD'
                    , 'RENAMEPAYSLIP'
                    , 'UPLOADPAYSLIP'
                    ));



   INSERT dbo.psc_program_alias_version (psc_key, LANGUAGE_CODE, LANGUAGE_DIALECT_CODE, psc_alias, psc_alias_desc, psc_pgm_parms, chgstamp)
   VALUES
     (N'AUDITBNK'         , N''          , N''        , N'AUDITBNK'         , N'Run Bank Audit Report.'                   , N''        , 0)
   , (N'AUDITBNK'         , N'EN'        , N''        , N'AUDITBNK'         , N'Run Bank Audit Report.'                   , N''        , 0)
   , (N'AUDITRPT'         , N''          , N''        , N'AUDITRPT'         , N'Run Audit Report.'                        , N''        , 0)
   , (N'AUDITRPT'         , N'EN'        , N''        , N'AUDITRPT'         , N'Run Audit Report.'                        , N''        , 0)
   , (N'DOWNLOAD'         , N''          , N''        , N'DOWNLOAD'         , N'Download Interface File'                  , N''        , 0)
   , (N'DOWNLOAD'         , N'EN'        , N''        , N'DOWNLOAD'         , N'Download Interface File'                  , N''        , 0)
   , (N'EVENT'            , N''          , N''        , N'EVENT'            , N'If File exists, generate Event'           , N''        , 0)
   , (N'EVENT'            , N'EN'        , N''        , N'EVENT'            , N'If File exists, generate Event'           , N''        , 0)
   , (N'EVENT2'           , N''          , N''        , N'EVENT2'           , N'If File exists, generate Event'           , N''        , 0)
   , (N'EVENT2'           , N'EN'        , N''        , N'EVENT2'           , N'If File exists, generate Event'           , N''        , 0)
   , (N'INTEBANK'         , N''          , N''        , N'INTEBANK'         , N'Download Bank Interface File'             , N''        , 0)
   , (N'INTEBANK'         , N'EN'        , N''        , N'INTEBANK'         , N'Download Bank Interface File'             , N''        , 0)
   , (N'INTERFACE'        , N''          , N''        , N'INTERFACE'        , N'Download Interface File'                  , N''        , 0)
   , (N'INTERFACE'        , N'EN'        , N''        , N'INTERFACE'        , N'Download Interface File'                  , N''        , 0)
   , (N'REPORT'           , N''          , N''        , N'REPORT'           , N'Send interface verification file.'        , N''        , 0)
   , (N'REPORT'           , N'EN'        , N''        , N'REPORT'           , N'Send interface verification file.'        , N''        , 0)
   , (N'SENDAUDIT'        , N''          , N''        , N'SENDAUDIT'        , N'Run Audit Report.'                        , N''        , 0)
   , (N'SENDAUDIT'        , N'EN'        , N''        , N'SENDAUDIT'        , N'Run Audit Report.'                        , N''        , 0)
   , (N'SENDFILE'         , N''          , N''        , N'SENDFILE'         , N'Send Files to Global HR'                  , N''        , 0)
   , (N'SENDFILE'         , N'EN'        , N''        , N'SENDFILE'         , N'Send Files to Global HR'                  , N''        , 0)
   , (N'UPDBANK'          , N''          , N''        , N'UPDBANK'          , N'Upload Bank Global HR File'               , N''        , 0)
   , (N'UPDBANK'          , N'EN'        , N''        , N'UPDBANK'          , N'Upload Bank Global HR File'               , N''        , 0)
   , (N'UPLOAD'           , N''          , N''        , N'UPLOAD'           , N'Upload Global HR File'                    , N''        , 0)
   , (N'UPLOAD'           , N'EN'        , N''        , N'UPLOAD'           , N'Upload Global HR File'                    , N''        , 0)
   , (N'RENAMEPAYSLIP'    , N''          , N''        , N'RENAMEPAYSLIP'    , N'Rename Payslip File'                      , N''        , 0)
   , (N'RENAMEPAYSLIP'    , N'EN'        , N''        , N'RENAMEPAYSLIP'    , N'Rename Payslip File'                      , N''        , 0)
   , (N'UPLOADPAYSLIP'    , N''          , N''        , N'UPLOADPAYSLIP'    , N'Upload Payslip File'                      , N''        , 0)
   , (N'UPLOADPAYSLIP'    , N'EN'        , N''        , N'UPLOADPAYSLIP'    , N'Upload Payslip File'                      , N''        , 0)

END
GO
