object DM: TDM
  OldCreateOrder = False
  Left = 375
  Top = 126
  Height = 596
  Width = 856
  object DBreport: TDatabase
    DatabaseName = 'DBreport'
    DriverName = 'ORACLE'
    LoginPrompt = False
    Params.Strings = (
      'SERVER NAME=DBDTOB'
      'USER NAME=rekon55'
      'PASSWORD=rekon55')
    SessionName = 'Default'
    Left = 16
    Top = 24
  end
  object QFinal_Report: TQuery
    DatabaseName = 'DBreport'
    Left = 88
    Top = 24
  end
  object DSFinal_Report: TDataSource
    DataSet = QFinal_Report
    Left = 200
    Top = 24
  end
  object Qkonfirmasi: TQuery
    DatabaseName = 'DBreport'
    Left = 336
    Top = 24
  end
  object DSkonfirmasi: TDataSource
    DataSet = Qkonfirmasi
    Left = 408
    Top = 24
  end
  object QSum_R_post: TQuery
    DatabaseName = 'DBreport'
    Left = 240
    Top = 144
  end
  object DQSum_R_post: TDataSource
    DataSet = QSum_R_post
    Left = 512
    Top = 136
  end
  object Qinsert_post: TQuery
    DatabaseName = 'DBreport'
    Left = 336
    Top = 120
  end
  object DSInsert_post: TDataSource
    DataSet = Qinsert_post
    Left = 336
    Top = 168
  end
  object Qfinal_report_Suspect_5: TQuery
    DatabaseName = 'DBreport'
    Left = 88
    Top = 136
  end
  object Qfinal_report_Suspect_5_count: TQuery
    DatabaseName = 'DBreport'
    Left = 88
    Top = 256
  end
  object QFinal_Report_count: TQuery
    DatabaseName = 'DBreport'
    Left = 88
    Top = 80
  end
  object Qkonfirmasi_count: TQuery
    DatabaseName = 'DBreport'
    Left = 336
    Top = 72
  end
  object QFinal_Report_DIST: TQuery
    DatabaseName = 'DBreport'
    Left = 88
    Top = 328
  end
  object QFinal_Report_DSIT_POST: TQuery
    DatabaseName = 'DBreport'
    Left = 296
    Top = 304
  end
  object QSUM_Final_Report_DSIT_POST: TQuery
    DatabaseName = 'DBreport'
    Left = 296
    Top = 360
  end
  object DataSource1: TDataSource
    Left = 512
    Top = 24
  end
  object DataSource2: TDataSource
    Left = 512
    Top = 80
  end
  object QFinal_Report_DSIT_POST_suspect5: TQuery
    DatabaseName = 'DBreport'
    Left = 296
    Top = 424
  end
  object QSUM_Final_Report_DSIT_POST_suspect5: TQuery
    DatabaseName = 'DBreport'
    Left = 296
    Top = 480
  end
  object Qfinal_report_Suspect_6: TQuery
    DatabaseName = 'DBreport'
    Left = 88
    Top = 200
  end
  object Qfinal_report_Suspect_6_BNI: TQuery
    DatabaseName = 'DBreport'
    Left = 64
    Top = 472
  end
  object QFinal_Report_DSIT_PRE: TQuery
    DatabaseName = 'DBreport'
    Left = 552
    Top = 344
  end
  object Dbreport_pre: TDatabase
    DatabaseName = 'DBreport_pre'
    DriverName = 'ORACLE'
    LoginPrompt = False
    Params.Strings = (
      'SERVER NAME=DPPREKON'
      'USER NAME=rekon55'
      'PASSWORD=rekon55')
    SessionName = 'Default'
    Left = 552
    Top = 208
  end
  object QFinal_Report_PRE: TQuery
    DatabaseName = 'DBreport'
    Left = 552
    Top = 296
  end
  object QFinal_Report_count_pre: TQuery
    DatabaseName = 'DBreport'
    Left = 552
    Top = 400
  end
  object QFinal_Report_25: TQuery
    DatabaseName = 'DBreport'
    Left = 432
    Top = 208
  end
  object QFinal_Report_DSIT_NTLS: TQuery
    DatabaseName = 'DBreport'
    Left = 712
    Top = 264
  end
  object QFinal_Report_NTLS: TQuery
    DatabaseName = 'DBreport'
    Left = 712
    Top = 216
  end
  object QFinal_Report_25_anak: TQuery
    DatabaseName = 'DBreport'
    Left = 432
    Top = 264
  end
  object Qrekap_rekon: TQuery
    DatabaseName = 'DBreport'
    Left = 88
    Top = 400
  end
end
