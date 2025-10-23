unit UDM;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TDM = class(TDataModule)
    DBreport: TDatabase;
    QFinal_Report: TQuery;
    DSFinal_Report: TDataSource;
    Qkonfirmasi: TQuery;
    DSkonfirmasi: TDataSource;
    QSum_R_post: TQuery;
    DQSum_R_post: TDataSource;
    Qinsert_post: TQuery;
    DSInsert_post: TDataSource;
    Qfinal_report_Suspect_5: TQuery;
    Qfinal_report_Suspect_5_count: TQuery;
    QFinal_Report_count: TQuery;
    Qkonfirmasi_count: TQuery;
    QFinal_Report_DIST: TQuery;
    QFinal_Report_DSIT_POST: TQuery;
    QSUM_Final_Report_DSIT_POST: TQuery;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    QFinal_Report_DSIT_POST_suspect5: TQuery;
    QSUM_Final_Report_DSIT_POST_suspect5: TQuery;
    Qfinal_report_Suspect_6: TQuery;
    Qfinal_report_Suspect_6_BNI: TQuery;
    QFinal_Report_DSIT_PRE: TQuery;
    Dbreport_pre: TDatabase;
    QFinal_Report_PRE: TQuery;
    QFinal_Report_count_pre: TQuery;
    QFinal_Report_25: TQuery;
    QFinal_Report_DSIT_NTLS: TQuery;
    QFinal_Report_NTLS: TQuery;
    QFinal_Report_25_anak: TQuery;
    Qrekap_rekon: TQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

uses UFutama;

{$R *.dfm}

end.
