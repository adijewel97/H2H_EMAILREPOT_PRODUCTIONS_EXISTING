unit UFutama;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, DBGrids, ComCtrls, ExtCtrls,
  IdComponent, IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP,
  IdBaseComponent, IdMessage,inifiles, jpeg, OleServer, ExcelXP;
  //,AdvGDIPicture, AdvGlassButton, AdvGlowButton;

type
  TFutama = class(TForm)
    B01: TBitBtn;
    B05: TBitBtn;
    ledFrom1: TLabeledEdit;
    MailMessage: TIdMessage;
    SMTP: TIdSMTP;
    AttachmentDialog: TOpenDialog;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    Bevel1: TBevel;
    Label9: TLabel;
    Bevel4: TBevel;
    Shape2: TShape;
    Shape3: TShape;
    Button1: TButton;
    Button2: TButton;
    Label4: TLabel;
    Panel18: TPanel;
    LJuser: TLabel;
    ledFrom: TComboBox;
    LJpass: TLabel;
    Epass: TEdit;
    PGutama: TPageControl;
    TabSheet1: TTabSheet;
    Panel6: TPanel;
    Label3: TLabel;
    Pemail: TPanel;
    Shape4: TShape;
    SpeedButton1: TSpeedButton;
    Edit_email: TLabeledEdit;
    RPchannel: TComboBox;
    Panel7: TPanel;
    TabSheet2: TTabSheet;
    Panel1: TPanel;
    Label2: TLabel;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    date_trans_awal: TDateTimePicker;
    date_trans_akhir: TDateTimePicker;
    Rchannel: TComboBox;
    Rproduk: TRadioGroup;
    RTindakan: TRadioGroup;
    BitBtn1: TBitBtn;
    ledHost: TLabeledEdit;
    StatusMemo: TMemo;
    CBANAK: TComboBox;
    MemoFinal_report1: TMemo;
    Panel13: TPanel;
    Panel3: TPanel;
    Panel8: TPanel;
    ledCC: TLabeledEdit;
    ledTo: TLabeledEdit;
    btnSendMail: TBitBtn;
    Panel9: TPanel;
    ledAttachment: TLabeledEdit;
    ledSubject: TLabeledEdit;
    btnAttachment: TBitBtn;
    MemoFinal_report: TRichEdit;
    Panel16: TPanel;
    TabSheet3: TTabSheet;
    Panel4: TPanel;
    Label10: TLabel;
    Label16: TLabel;
    GroupBox1: TGroupBox;
    Label11: TLabel;
    date_trans_awal_dist: TDateTimePicker;
    date_trans_akhir_dist: TDateTimePicker;
    CBChannel_DIST: TComboBox;
    RadioGroup1: TRadioGroup;
    RTindakan_DIST: TRadioGroup;
    BTNlihat_DIST: TBitBtn;
    LabeledEdit1: TLabeledEdit;
    Memo1: TMemo;
    CBdist: TComboBox;
    Panel10: TPanel;
    Panel5: TPanel;
    Panel11: TPanel;
    Led_cc_dist: TLabeledEdit;
    Led_to_dist: TLabeledEdit;
    BTNsend_DIST: TBitBtn;
    Panel12: TPanel;
    BitBtn3: TBitBtn;
    Led_atc_dist: TLabeledEdit;
    Led_subjek_dist: TLabeledEdit;
    Memo_FN_DIST: TMemo;
    Panel17: TPanel;
    Panel15: TPanel;
    BitBtn2: TBitBtn;
    Blog: TBitBtn;
    Label5: TLabel;
    Label6: TLabel;
    //rev adi Blog: TAdvGlowButton;
    //rev adi AdvGDIPPicture1: TAdvGDIPPicture;
     // 01 login form
     procedure login_me;

    procedure B1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure To_txtClick(Sender: TObject);
    procedure B01Click(Sender: TObject);
    procedure BfilterClick(Sender: TObject);
    procedure Qfinal_Pos;
    procedure Qfinal_Pos_H2H;
    procedure Insert_Report_Post(channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string);
    procedure Insert_Report_Pre(channel,jenis,KDPP,nama_bank,TGL_REKON,suspect,lembar,rpbayar :string);
    procedure Final_report_suspect_5;
    procedure Final_report_suspect_6;
    procedure Final_report_DIST_POST_suspect5;
    procedure Final_report_DIST_POST;
    procedure Final_report_DIST_NTLS;
    procedure Final_report_DIST_POST_6;
    procedure Final_report_DIST_PRE;
    procedure btnSendMailClick(Sender: TObject);
    procedure SMTPStatus(ASender: TObject; const AStatus: TIdStatus;
    const AStatusText: String);
    procedure GetSettings;
    procedure BitBtn1Click(Sender: TObject);
    procedure RchannelChange(Sender: TObject);
    procedure btnAttachmentClick(Sender: TObject);
    procedure BpassClick(Sender: TObject);
    procedure BTNlihat_DISTClick(Sender: TObject);
    procedure konfirmasi_distribusi;
    procedure Final_distribusi;
    procedure CBChannel_DISTChange(Sender: TObject);
    procedure BTNsend_DISTClick(Sender: TObject);
    function CurrText: TTextAttributes;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure loadparam;
    //procedure loadalamat(schannel:TComboBox;salamat:TLabeledEdit);
    //procedure loadalamat(schannel:String;salamat:TLabeledEdit);
    procedure loadalamat(schannel:String);
    procedure SpeedButton1Click(Sender: TObject);
    procedure anakusaha;
    Procedure anakusaha_h2h;
    procedure RTindakanClick(Sender: TObject);
    procedure Final_report_25;
    procedure Final_report_25_anak;
    //procedure BloginClick(Sender: TObject);
    procedure BlogClick(Sender: TObject);
    //procedure BitBtn4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Fappdir,FConfigFile : string;
    SVar_Final_report : TStrings;
    vfile : textfile ;
    count_rekap : Integer;

  end;

var
  Futama: TFutama;
  TNS,TNSSIPM,TNSLOG,USERSIPM,PASSSIPM,USERLOG,PASSLOG,USER,PASS,FConfigFile,
  vheadertableline, vheadertable, vheadertabletotal,vheadertablespace1 :String;

  MyEmailHostIp, MyEmailUser, MyEmailPassword : String;
  MyEmailPort : integer;

implementation

uses UDM,Unitmystrings, DBTables, StrUtils;

{$R *.dfm}
// 01 login form
procedure TFutama.login_me;
var
user,s : string;
begin
 Futama.Cursor := crHourGlass;
 MailMessage.From.Address := ledFrom.Text  ;
 MailMessage.Recipients.EMailAddresses := 'adi.setiadi@iconpln.co.id';
 MailMessage.Subject := 'Login';

  //'webmail.pln.co.id'; //'mail.iconpln.co.id'; //'webmail.pln.co.id'; //'202.162.220.2'; //webmail.pln.co.id;
  s := ledfrom.Items[ledfrom.itemindex];
  if (MyEmailHostIp =  'webmail.pln.co.id') Then Begin
      user := 'pusat\'+copy(s,1,Pos('@',s)-1);
  End else Begin
      user := copy(s,1,Pos('@',s)-1);
  end;

  //Rev Adis Seting Email Server
  //MyEmailHostIp   := 'mail.iconpln.co.id';
  //MyEmailPort     := 0; //443;
  MyEmailUser     := user;
  MyEmailPassword := Epass.Text;

  //showmessage('chek 1 : '+ user);
    try
      SMTP.Disconnect;
      //Rev adis smtp.Host := ledHost.Text; // JABARMAIL.jabar.corp.pln.co.id
      SMTP.Host   :=  MyEmailHostIp;
      if MyEmailPort <> 0 Then Begin SMTP.Port     := MyEmailPort; end;
      SMTP.AuthenticationType := atLogin;
      SMTP.Username := MyEmailUser;
      SMTP.Password := MyEmailPassword;

      SMTP.Connect(1000);
      //MemoFinal_report.Lines.Assign(smtp.AuthSchemesSupported);

      SMTP.Send(MailMessage);

      PGutama.Visible := true ;
      //PGutama.Enabled := true ;
      ledFrom.Visible := false;
      epass.Visible := false;
      //rev adi
      Blog.Visible := false;
      LJuser.Visible := false;
      ljpass.Visible := false;
      loadparam;
      //Shape1.Visible :=false;
      Panel18.Visible :=false;
      WindowState := wsMaximized;
    Except
      on e : Exception do begin
          Futama.Cursor := crNone;
          MessageDlg('Periksa Kembali password atau username. '+#13#10#13#10+e.Message,mtWarning,[mbok],0);
          PGutama.Visible := false ;
          ledFrom.Visible := true;
          epass.Visible := true;
          //rev adi
          Blog.Visible := true;
          LJuser.Visible := True;
          ljpass.Visible := true;
      end;
    end;
    PGutama.Pages[2].TabVisible := false;
    Futama.Cursor := crNone;
end;

function  Denkrip(vdata:string; vOpr:string):string;
var
   pnj,j :integer;
   vCh : String;
begin
    pnj :=75;
    vCh :='';
    for j :=1 to length(vdata) do begin
       if vOpr = '+' then
          vCh := vCh + chr(ord(vdata[j]) + pnj)
       else vCh := vCh + chr(ord(vdata[j]) - pnj);
    end ;
    Denkrip := vCh;
end;

function TFutama.CurrText: TTextAttributes;
begin
  if MemoFinal_report.SelLength > 0 then Result := MemoFinal_report.SelAttributes
  else Result := MemoFinal_report.DefAttributes;
end;

procedure TFutama.loadparam;
  var
  F: TIniFile;
  i, n: integer;
begin
  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
  Rchannel.Items.Clear;
  n := F.ReadInteger('SWITCHER', 'JUMLAH', 5);
    for i:=1 to n do begin
      Rchannel.Items.Add(F.ReadString('SWITCHER', IntToStr(i),  ''));
      RPchannel.Items.Add(F.ReadString('SWITCHER', IntToStr(i),  ''));
    end;
end;

//procedure TFutama.loadalamat(schannel:TComboBox;salamat:TLabeledEdit);
//procedure TFutama.loadalamat(schannel:String;salamat:TlabeledEdit);
procedure TFutama.loadalamat(schannel:String);
  var
  F: TIniFile;
  i, n: integer;
begin

  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
    ledTo.Text := F.ReadString('ALAMAT', schannel,  '');
  {
  if schannel.ItemIndex = 0 then begin
      salamat.Text := F.ReadString('ALAMAT', 'ARTAJASA',  '');
  end else if schannel.ItemIndex = 1 then begin
      salamat.Text :=  F.ReadString('ALAMAT', 'JTL',  '');
  end else if schannel.ItemIndex = 2 then begin
      salamat.Text :=  F.ReadString('ALAMAT', 'FM',  '');
  end else if schannel.ItemIndex = 3 then begin
      salamat.Text :=  F.ReadString('ALAMAT', 'SYB',  '');
  end else if schannel.ItemIndex = 4 then begin
      salamat.Text :=  F.ReadString('ALAMAT', 'GSP',  '');
  end else if schannel.ItemIndex = 5 then begin
      salamat.Text :=  F.ReadString('ALAMAT', 'VSI',  '');
  end else if schannel.ItemIndex = 6 then begin
      salamat.Text :=  F.ReadString('ALAMAT', 'NR',  '');
  end else if schannel.ItemIndex = 7 then begin
      salamat.Text :=  F.ReadString('ALAMAT', 'ST',  '');
  end else if schannel.ItemIndex  = 8 then begin
      salamat.Text :=   F.ReadString('ALAMAT', 'MGK',  '');
  end;
   }
      //ledCC.text := 'peri.permana@pln.co.id; muslim69@pln.co.id;s.ismanto@pln.co.id;dewi.sintawati@pln.co.id';
      //ledCC.text := 'peri.permana@pln.co.id; muslim69@pln.co.id;s.ismanto@pln.co.id;dewi.sintawati@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;Tyastuti@pln.co.id;ratna.srimulyanti@pln.co.id;';
      //ledCC.Text :=ledCC.Text + 'nindita.sri@pln.co.id;fakhrul.raji@pln.co.id;arih.h.anwari@pln.co.id';


end;


Procedure TFutama.anakusaha;
  var
  F: TIniFile;
  intern :string;
  tg1,tg2,header,distribusi,usr,judul_post,judul_pre,judul_ntls :string;

  i : integer;
  clembar_post,CRPbayar_post,clembar_pre,CRPbayar_pre,clembar_ntls,CRPbayar_ntls,clembar,CRPbayar: double;
  dist,channel,jenis,kode_bank,nama_bank,nama_transaksi,tgltrans,suspect,lembar,rpbayar,tglbayar,tgl_rekon,jenis_post, tgltrans_post ,lembar_post ,rpbayar_post :string;
  kddist,nama_distribusi:string;
begin

  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
  intern := f.ReadString('INTERN','PUSAT','');

    tg1 := formatdatetime('dd',date_trans_awal.Date);
    tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir.Date);


If CBANAK.ItemIndex = -1 then begin
  Showmessage('Anak Perusahaan Harus DiPilih.');
end else If (CBANAK.ItemIndex = 0)or (CBANAK.ItemIndex = 1) then begin
    if CBANAK.ItemIndex = 0 then begin
      distribusi        :='15';
      nama_distribusi :='BATAM';
      judul_post        :='POSTPAID_BATAM';
      judul_pre         :='PREPAID_BATAM';
      judul_ntls        :='NONTAGLIS_BATAM';
    end else if CBANAK.ItemIndex = 1 then begin
      distribusi        := '25';
      nama_distribusi :='TARAKAN';
      judul_post        :='POSTPAID_TARAKAN';
      judul_pre         :='PREPAID_TARAKAN';
      judul_ntls        :='NONTAGLIS_TARAKAN';
    end;
    
    usr  := distribusi;
    if date_trans_awal.Date <> date_trans_akhir.Date then begin
      header := 'Bersama ini kami kirimkan Report Transaksi ' + nama_distribusi + ' tgl : ' +tg1 +' - '+tg2+' '+', sebagai berikut :';
    end else begin
      header := 'Bersama ini kami kirimkan Report Transaksi ' + nama_distribusi+ ' tgl : ' +tg2+' '+', sebagai berikut :';
    end;

    MemoFinal_report.Clear;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
    MemoFinal_report.Lines.Add(header);
    MemoFinal_report.Lines.Add('');

    If (Rproduk.ItemIndex = 0) Then Begin
          {POSTPAID}
          dm.QFinal_Report.Close;
          dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_ANAK.sql'));
          dm.QFinal_Report.parambyname('tg1').AsString      := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report.parambyname('tg2').AsString      := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report.parambyname('KD_DIST').AsString  := usr;
          dm.QFinal_Report.open;

          dm.QFinal_Report_DSIT_POST.Close;
          dm.QFinal_Report_DSIT_POST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_ANAK_DIST.sql'));
          //dm.QFinal_Report_DSIT_POST.SQL.Text                    := StringReplace(dm.QFinal_Report_DSIT_POST.SQL.Text, ':judul',judul_post, [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_DSIT_POST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_DSIT_POST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_DSIT_POST.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_DSIT_POST.open;

          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          while not dm.QFinal_Report.Eof do begin
                channel	  := PadR(dm.QFinal_Report.FieldByName('PRODUK').AsString,20,' ') ;
                jenis     := PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,9,' ') ;
                kode_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
                nama_bank	:= PadR(dm.QFinal_Report.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
                tgltrans	:= PadR(dm.QFinal_Report.FieldByName('tgltrans').AsString,10,' ') ;
                //suspect 	:= PadR(dm.QFinal_Report.FieldByName('suspect').AsString,11,' ') ;
                lembar    := dm.QFinal_Report.FieldByName('lembar').AsString;
                rpbayar   := dm.QFinal_Report.FieldByName('rpbayar').AsString;

                clembar   := clembar + StrToFloat(lembar);
                Crpbayar  := crpbayar+ StrToFloat(RPbayar);

                lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('lembar').AsFloat),11,' ') ;
                rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('rpbayar').AsFloat),20,' ');
                MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
                dm.QFinal_Report.Next;
          end;

          MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
          MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );

          clembar_post:=0;CRPbayar_post:=0;

          //Produk perkode dist
          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('');

          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Anak Perusahaan per produk sesuai request, sbb :');
          MemoFinal_report.Lines.Add('');

          MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('PRODUK',20,' ')+CHR(9)+padr('TGL_BAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_DSIT_POST.Eof do begin
              jenis_post     := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('PRODUK').AsString,20,' ') ;
              tgltrans_post	 := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('tgltrans').AsString,9,' ') ;
              lembar_post    := dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsString;
              rpbayar_post   := dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsString;

              clembar_post   := clembar_post + StrToFloat(lembar_post);
              Crpbayar_post  := crpbayar_post+ StrToFloat(rpbayar_post);

              lembar_post    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar_post	 := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis_post+CHR(9)+tgltrans_post+CHR(9)+ Lembar_post+ CHR(9)+rpbayar_post);
              dm.QFinal_Report_DSIT_POST.Next;
          end;

          //Rev adis kd gerak 25
          dm.QFinal_Report_25_anak.Close;
          dm.QFinal_Report_25_anak.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_ANAK_25.sql'));
          //dm.QFinal_Report_25_anak.SQL.Text := StringReplace(dm.QFinal_Report_25_anak.SQL.Text, ':usr',usr , [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_25_anak.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_25_anak.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_25_anak.parambyname('kd_dist').AsString := usr;
          dm.QFinal_Report_25_anak.open;
          Final_report_25_anak;

     end Else If (Rproduk.ItemIndex = 1) Then Begin
          {PREPAID}
          //showmessage('chek pre anak 1');
          dm.QFinal_Report_PRE.Close;
          dm.QFinal_Report_PRE.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_PRE_ANAK.sql'));
          dm.QFinal_Report_PRE.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_PRE.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_PRE.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_PRE.open;

          dm.QFinal_Report_DSIT_PRE.Close;
          dm.QFinal_Report_DSIT_PRE.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_PRE_ANAK_DIST.sql'));
          dm.QFinal_Report_DSIT_PRE.SQL.Text := StringReplace(dm.QFinal_Report_DSIT_PRE.SQL.Text, ':judul',judul_pre , [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_DSIT_PRE.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_DSIT_PRE.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_DSIT_PRE.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_DSIT_PRE.open;

          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('');

          MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Anak Perusahaan per produk sesuai request, sbb :');
          MemoFinal_report.Lines.Add('');

          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          while not dm.QFinal_Report_PRE.Eof do begin
                channel	  := PadR(dm.QFinal_Report_PRE.FieldByName('PRODUK').AsString,20,' ') ;
                jenis     := PadR(dm.QFinal_Report_PRE.FieldByName('kode_bank').AsString,9,' ') ;
                kode_bank	:= PadR(dm.QFinal_Report_PRE.FieldByName('nama_bank').AsString,30,' ') ;
                nama_bank	:= PadR(dm.QFinal_Report_PRE.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
                tgltrans	:= PadR(dm.QFinal_Report_PRE.FieldByName('tglbayar').AsString,10,' ') ;
                //suspect 	:= PadR(dm.QFinal_Report_PRE.FieldByName('suspect').AsString,11,' ') ;
                lembar    := dm.QFinal_Report_PRE.FieldByName('lembar').AsString;
                rpbayar   := dm.QFinal_Report_PRE.FieldByName('rpbayar').AsString;

                clembar   := clembar + StrToFloat(lembar);
                Crpbayar  := crpbayar+ StrToFloat(RPbayar);

                lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_PRE.FieldByName('lembar').AsFloat),11,' ') ;
                rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_PRE.FieldByName('rpbayar').AsFloat),20,' ');

                MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
                dm.QFinal_Report_PRE.Next;
          end;
         //showmessage('chek pre anak 3');
         //Rev adis total
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
         clembar_pre:=0;CRPbayar_pre:=0;

          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Anak Perusahaan per produk sesuai request, sbb :');
          MemoFinal_report.Lines.Add('');

         MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('PRODUK',20,' ')+CHR(9)+padr('TGL_BAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
         MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
         while not dm.QFinal_Report_DSIT_PRE.Eof do begin
              jenis_post     := PadR(dm.QFinal_Report_DSIT_PRE.FieldByName('PRODUK').AsString,20,' ') ;
              tgltrans_post	 :=  PadR(dm.QFinal_Report_DSIT_PRE.FieldByName('tglbayar').AsString,9,' ') ;
              lembar_post    := dm.QFinal_Report_DSIT_PRE.FieldByName('lembar').AsString;
              rpbayar_post   := dm.QFinal_Report_DSIT_PRE.FieldByName('rpbayar').AsString;

              clembar_post   := clembar_post + StrToFloat(lembar_post);
              Crpbayar_post  := crpbayar_post+ StrToFloat(rpbayar_post);

              lembar_post    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_PRE.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar_post	 := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_PRE.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis_post+CHR(9)+tgltrans_post+CHR(9)+ Lembar_post+ CHR(9)+rpbayar_post);
              dm.QFinal_Report_DSIT_PRE.Next;
          end;

     end Else If (Rproduk.ItemIndex = 2) Then Begin
          {nontaglis}
          dm.QFinal_Report_NTLS.Close;
          dm.QFinal_Report_NTLS.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_NTLS_ANAK_H2H.sql'));
          dm.QFinal_Report_NTLS.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_NTLS.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_NTLS.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_NTLS.open;
          //showmessage(dm.QFinal_Report_NTLS.SQL.Text);

          dm.QFinal_Report_DSIT_NTLS.Close;
          dm.QFinal_Report_DSIT_NTLS.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_NTLS_ANAK_DIST.sql'));
          dm.QFinal_Report_DSIT_NTLS.SQL.Text := StringReplace(dm.QFinal_Report_DSIT_NTLS.SQL.Text, ':usr',usr , [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_DSIT_NTLS.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_DSIT_NTLS.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_DSIT_NTLS.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_DSIT_NTLS.open;   

          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          while not dm.QFinal_Report_NTLS.Eof do begin
                channel	  := PadR(dm.QFinal_Report_NTLS.FieldByName('PRODUK').AsString,20,' ') ;
                jenis     := PadR(dm.QFinal_Report_NTLS.FieldByName('kode_bank').AsString,9,' ') ;
                kode_bank	:= PadR(dm.QFinal_Report_NTLS.FieldByName('nama_bank').AsString,30,' ') ;
                nama_bank	:= PadR(dm.QFinal_Report_NTLS.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
                tgltrans	:= PadR(dm.QFinal_Report_NTLS.FieldByName('rpbayar').AsString,10,' ') ;
                //suspect 	:= PadR(dm.QFinal_Report_PRE.FieldByName('suspect').AsString,11,' ') ;
                lembar    := dm.QFinal_Report_NTLS.FieldByName('lembar').AsString;
                rpbayar   := dm.QFinal_Report_NTLS.FieldByName('rpbayar').AsString;

                clembar   := clembar + StrToFloat(lembar);
                Crpbayar  := crpbayar+ StrToFloat(RPbayar);

                lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_NTLS.FieldByName('lembar').AsFloat),11,' ') ;
                rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_NTLS.FieldByName('rpbayar').AsFloat),20,' ');

                MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
                dm.QFinal_Report_NTLS.Next;
          end;

         //Rev adis total
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
         clembar_pre:=0;CRPbayar_pre:=0;

         MemoFinal_report.Lines.Add('');
         MemoFinal_report.Lines.Add('');
         MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Anak Perusahaan per produk sesuai request, sbb :');
         MemoFinal_report.Lines.Add('');
         MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('PRODUK',20,' ')+CHR(9)+padr('TGL_BAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
         MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
         while not dm.QFinal_Report_DSIT_NTLS.Eof do begin
              jenis_post     := PadR(dm.QFinal_Report_DSIT_NTLS.FieldByName('jenis').AsString,20,' ') ;
              tgltrans_post	 :=  PadR(dm.QFinal_Report_DSIT_NTLS.FieldByName('tgltrans').AsString,9,' ') ;
              lembar_post    := dm.QFinal_Report_DSIT_NTLS.FieldByName('lembar').AsString;
              rpbayar_post   := dm.QFinal_Report_DSIT_NTLS.FieldByName('rpbayar').AsString;

              clembar_post   := clembar_post + StrToFloat(lembar_post);
              Crpbayar_post  := crpbayar_post+ StrToFloat(rpbayar_post);

              lembar_post    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_NTLS.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar_post	 := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_NTLS.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis_post+CHR(9)+tgltrans_post+CHR(9)+ Lembar_post+ CHR(9)+rpbayar_post);
              dm.QFinal_Report_DSIT_NTLS.Next;
          end;


          MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',clembar_pre+Clembar_post),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar_pre+Crpbayar_post),20,' '));
          MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
      end;

      //showmessage('chek pre anak 4');

      if date_trans_awal.Date <> date_trans_akhir.Date then begin
        ledSubject.Text := 'P2APST - REPORT ANAK PERUSAHAAN  '+distribusi +#32+tg1 +' - '+tg2;
       end else begin
        ledSubject.Text := 'P2APST - REPORT ANAK PERUSAHAAN   '+distribusi +#32+ tg2+#32;
      end;

  ledTo.Text := intern;
  ledCC.text := 'arfen.effendi@pln.co.id;s.ismanto@pln.co.id'; 

end;


end;

//rev adis h2h
Procedure TFutama.anakusaha_h2h;
  var
  F: TIniFile;
  intern :string;
  tg1,tg2,header,distribusi,usr,judul_post,judul_pre,judul_ntls :string;

  i : integer;
  clembar_post,CRPbayar_post,clembar_pre,CRPbayar_pre,clembar_ntls,CRPbayar_ntls,clembar,CRPbayar: double;
  dist,channel,jenis,kode_bank,nama_bank,nama_transaksi,tgltrans,suspect,lembar,rpbayar,tglbayar,tgl_rekon,jenis_post, tgltrans_post ,lembar_post ,rpbayar_post :string;
  kddist,nama_distribusi:string;
begin

  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
  intern := f.ReadString('INTERN','PUSAT','');

    tg1 := formatdatetime('dd',date_trans_awal.Date);
    tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir.Date);


If CBANAK.ItemIndex = -1 then begin
  Showmessage('Anak Perusahaan Harus DiPilih.');
end else If (CBANAK.ItemIndex = 0)or (CBANAK.ItemIndex = 1) then begin
    if CBANAK.ItemIndex = 0 then begin
      distribusi        :='15';
      nama_distribusi :='BATAM';
      judul_post        :='POSTPAID_BATAM';
      judul_pre         :='PREPAID_BATAM';
      judul_ntls        :='NONTAGLIS_BATAM';
    end else if CBANAK.ItemIndex = 1 then begin
      distribusi        := '25';
      nama_distribusi :='TARAKAN';
      judul_post        :='POSTPAID_TARAKAN';
      judul_pre         :='PREPAID_TARAKAN';
      judul_ntls        :='NONTAGLIS_TARAKAN';
    end;
    
    usr  := distribusi;

    if date_trans_awal.Date <> date_trans_akhir.Date then begin
      header := 'Bersama ini kami kirimkan Report Transaksi ' + nama_distribusi + ' tgl : ' +tg1 +' - '+tg2+' '+', sebagai berikut :';
    end else begin
      header := 'Bersama ini kami kirimkan Report Transaksi ' + nama_distribusi+ ' tgl : ' +tg2+' '+', sebagai berikut :';
    end;

          {POSTPAID}
          dm.QFinal_Report.Close;
          dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_ANAK_H2H.sql'));
          dm.QFinal_Report.parambyname('tg1').AsString      := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report.parambyname('tg2').AsString      := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report.parambyname('KD_DIST').AsString  := usr;
          dm.QFinal_Report.open;

          dm.QFinal_Report_DSIT_POST.Close;
          dm.QFinal_Report_DSIT_POST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_ANAK_DIST.sql'));
          dm.QFinal_Report_DSIT_POST.SQL.Text                    := StringReplace(dm.QFinal_Report_DSIT_POST.SQL.Text, ':judul',judul_post, [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_DSIT_POST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_DSIT_POST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_DSIT_POST.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_DSIT_POST.open;

          MemoFinal_report.Clear;
          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
          MemoFinal_report.Lines.Add(header);
          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('JENIS',10,' ')+CHR(9)+padr('KODE_BANK',12,' ')+CHR(9)+padr('NAMA_BANK',30,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


          while not dm.QFinal_Report.Eof do begin
              channel	  := PadR(dm.QFinal_Report.FieldByName('Channel').AsString,10,' ') ;
              jenis     := PadR(dm.QFinal_Report.FieldByName('jenis').AsString,10,' ') ;
              kode_bank	:= PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,12,' ') ;
              nama_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report.FieldByName('rpbayar').AsString;

              clembar_post   := clembar_post + StrToFloat(lembar);
              Crpbayar_post  := Crpbayar_post+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              dm.QFinal_Report.Next;
          end;
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add( padr('Total ',10,' ')+CHR(9)+padr(' ',12,' ')+CHR(9)+padr(' ',30,' ')+CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',Clembar_post),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar_post),20,' '));
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          
          clembar_post:=0;CRPbayar_post:=0;

          {PREPAID}

          dm.QFinal_Report_PRE.Close;
          dm.QFinal_Report_PRE.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_PRE_ANAK_H2H.sql'));
          dm.QFinal_Report_PRE.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_PRE.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_PRE.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_PRE.open;

          dm.QFinal_Report_DSIT_PRE.Close;
          dm.QFinal_Report_DSIT_PRE.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_PRE_ANAK_DIST.sql'));
          dm.QFinal_Report_DSIT_PRE.SQL.Text := StringReplace(dm.QFinal_Report_DSIT_PRE.SQL.Text, ':judul',judul_pre , [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_DSIT_PRE.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_DSIT_PRE.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_DSIT_PRE.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_DSIT_PRE.open;

          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('');

          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('JENIS',12,' ')+CHR(9)+padr('KODE_BANK',10,' ')+CHR(9)+padr('NAMA BANK',30,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  LEMBAR',10,' ')+CHR(9)+padL(' RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

           while not dm.QFinal_Report_PRE.Eof do begin
                  //channel	  := PadR(dm.QFinal_Report.FieldByName('Channel').AsString,10,' ') ;
                  jenis     := PadR(dm.QFinal_Report_PRE.FieldByName('jenis').AsString,12,' ') ;
                  kode_bank	:= PadR(dm.QFinal_Report_PRE.FieldByName('kode_bank').AsString,10,' ') ;
                  nama_bank	:= PadR(dm.QFinal_Report_PRE.FieldByName('nama_bank').AsString,30,' ') ;
                  tglbayar	:= PadR(dm.QFinal_Report_PRE.FieldByName('TGLBAYAR').AsString,10,' ');
                  tgl_rekon	:= PadR(dm.QFinal_Report_PRE.FieldByName('tgl_rekon').AsString,10,' ') ;
                  lembar    := dm.QFinal_Report_PRE.FieldByName('lembar').AsString;
                  rpbayar   := dm.QFinal_Report_PRE.FieldByName('rpbayar').AsString;

                  clembar_pre   := clembar_pre + StrToFloat(lembar);
                  CRPbayar_pre  := CRPbayar_pre+ StrToFloat(RPbayar);

                  lembar    := PadL(Formatfloat('#,##0',dm.QFinal_Report_PRE.FieldByName('lembar').Asfloat),10,' ') ;
                  rpbayar	  := PadL(Formatfloat('#,##0',dm.QFinal_Report_PRE.FieldByName('rpbayar').AsFloat),20,' ');
                  MemoFinal_report.Lines.Add( jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tglbayar+CHR(9)+lembar+CHR(9)+rpbayar);
                  dm.QFinal_Report_PRE.Next;
           end;

          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add( padr('TOTAL',12,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',30,' ') +CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',clembar_pre),10,' ')+CHR(9)+padl(formatfloat('#,###0',CRPbayar_pre),20,' '));
          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

          clembar_pre:=0;CRPbayar_pre:=0;

          {nontaglis}
          dm.QFinal_Report_NTLS.Close;
          dm.QFinal_Report_NTLS.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_NTLS_ANAK_H2H.sql'));
          dm.QFinal_Report_NTLS.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_NTLS.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_NTLS.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_NTLS.open;

          dm.QFinal_Report_DSIT_NTLS.Close;
          dm.QFinal_Report_DSIT_NTLS.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_NTLS_ANAK_DIST.sql'));
          dm.QFinal_Report_DSIT_NTLS.SQL.Text := StringReplace(dm.QFinal_Report_DSIT_NTLS.SQL.Text, ':usr',usr , [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_DSIT_NTLS.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_DSIT_NTLS.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_DSIT_NTLS.parambyname('KD_DIST').AsString := usr;
          dm.QFinal_Report_DSIT_NTLS.open;

          
          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('JENIS',12,' ')+CHR(9)+padr('KODE_BANK',10,' ')+CHR(9)+padr('NAMA BANK',30,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  LEMBAR',10,' ')+CHR(9)+padL(' RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );


          while not dm.QFinal_Report_NTLS.Eof do begin

              jenis           := PadR(dm.QFinal_Report_NTLS.FieldByName('jenis').AsString,12,' ') ;
              kode_bank	      := PadR(dm.QFinal_Report_NTLS.FieldByName('kode_bank').AsString,10,' ') ;
              nama_bank	      := PadR(dm.QFinal_Report_NTLS.FieldByName('nama_bank').AsString,30,' ') ;
              tgltrans	      := PadR(dm.QFinal_Report_NTLS.FieldByName('tglbayar').AsString,10,' ') ;
              lembar          := dm.QFinal_Report_NTLS.FieldByName('lembar').AsString;
              rpbayar         := dm.QFinal_Report_NTLS.FieldByName('rpbayar').AsString;

              clembar_ntls   := clembar_ntls + StrToFloat(lembar);
              CRPbayar_ntls  := CRPbayar_ntls+ StrToFloat(RPbayar);

              lembar          := PadL(FormatFloat('#,##0',dm.QFinal_Report_NTLS.FieldByName('LEMBAR').AsFloat),10,' ') ;
              rpbayar	        := PadL(FormatFloat('#,##0',dm.QFinal_Report_NTLS.FieldByName('RPBAYAR').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tglbayar+CHR(9)+lembar+CHR(9)+rpbayar);

              dm.QFinal_Report_NTLS.Next;
          end;

          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add( padr('TOTAL',12,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',30,' ') +CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',clembar_ntls),10,' ')+CHR(9)+padl(formatfloat('#,###0',CRPbayar_ntls),20,' '));
          MemoFinal_report.Lines.Add(padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

          clembar_ntls:=0;CRPbayar_ntls:=0;

      MemoFinal_report.Lines.Add('');
      MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Anak Perusahaan per produk sesuai request, sbb :');
      MemoFinal_report.Lines.Add('');

      MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
      MemoFinal_report.Lines.Add(padr('JENIS',20,' ')+CHR(9)+padr('TGL_BAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
      MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_DSIT_POST.Eof do begin

              jenis_post     := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('jenis').AsString,20,' ') ;
              tgltrans_post	:=  PadR(dm.QFinal_Report_DSIT_POST.FieldByName('tgltrans').AsString,9,' ') ;
              lembar_post    := dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsString;
              rpbayar_post   := dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsString;

              clembar_post   := clembar_post + StrToFloat(lembar_post);
              Crpbayar_post  := crpbayar_post+ StrToFloat(rpbayar_post);

              lembar_post    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar_post	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis_post+CHR(9)+tgltrans_post+CHR(9)+ Lembar_post+ CHR(9)+rpbayar_post);

              //MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_DSIT_POST.Next;
          end;

          while not dm.QFinal_Report_DSIT_PRE.Eof do begin
              jenis     := PadR(dm.QFinal_Report_DSIT_PRE.FieldByName('jenis').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_DSIT_PRE.FieldByName('tglbayar').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_DSIT_PRE.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_DSIT_PRE.FieldByName('rpbayar').AsString;

              clembar_pre   :=  clembar_pre + StrToFloat(lembar);
              crpbayar_pre   := crpbayar_pre + StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_PRE.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_PRE.FieldByName('rpbayar').AsFloat),20,' ');
              //MemoFinal_report.Lines.Add( jenis_post+CHR(9)+tgltrans+CHR(9)+ Lembar_post+ CHR(9)+rpbayar_post);
              MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar + CHR(9)+rpbayar);

              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_DSIT_PRE.Next;
          end;

          while not dm.QFinal_Report_DSIT_NTLS.Eof do begin

              jenis_post     := PadR(dm.QFinal_Report_DSIT_NTLS.FieldByName('jenis').AsString,20,' ') ;
              tgltrans_post	 :=  PadR(dm.QFinal_Report_DSIT_NTLS.FieldByName('tgltrans').AsString,9,' ') ;
              lembar_post    := dm.QFinal_Report_DSIT_NTLS.FieldByName('lembar').AsString;
              rpbayar_post   := dm.QFinal_Report_DSIT_NTLS.FieldByName('rpbayar').AsString;

              clembar_post   := clembar_post + StrToFloat(lembar_post);
              Crpbayar_post  := crpbayar_post+ StrToFloat(rpbayar_post);

              lembar_post    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_NTLS.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar_post	 := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_NTLS.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis_post+CHR(9)+tgltrans_post+CHR(9)+ Lembar_post+ CHR(9)+rpbayar_post);
              dm.QFinal_Report_DSIT_NTLS.Next;
          end;


    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
    MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',clembar_pre+Clembar_post),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar_pre+Crpbayar_post),20,' '));
    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

    //exit;

   // if UpperCase(usr) = '25' then begin
          dm.QFinal_Report_25_anak.Close;
          dm.QFinal_Report_25_anak.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_ANAK_25.sql'));
          //dm.QFinal_Report_25_anak.SQL.Text := StringReplace(dm.QFinal_Report_25_anak.SQL.Text, ':usr',usr , [rfReplaceAll, rfIgnoreCase]);
          dm.QFinal_Report_25_anak.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
          dm.QFinal_Report_25_anak.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
          dm.QFinal_Report_25_anak.parambyname('kd_dist').AsString := usr;
          dm.QFinal_Report_25_anak.open;
      Final_report_25_anak;
    //end;

          //Final_report_DIST_PRE;
         //Qfinal_post;
         //Final_report_DIST_POST;

          if date_trans_awal.Date <> date_trans_akhir.Date then begin
            ledSubject.Text := 'P2APST - REPORT ANAK PERUSAHAAN  '+distribusi +#32+tg1 +' - '+tg2;
           end else begin
            ledSubject.Text := 'P2APST - REPORT ANAK PERUSAHAAN   '+distribusi +#32+ tg2+#32;
          end;

  ledTo.Text := intern;
  ledCC.text := 'arfen.effendi@pln.co.id;muslim69@pln.co.id;s.ismanto@pln.co.id;dewi.sintawati@pln.co.id';


end;

end;



procedure TFutama.Final_report_DIST_NTLS;
var
i : integer;
clembar,CRPbayar : double;
dist,channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('* Dan berikut adalah Summary Transaksi NonTaglis Terpusat per distribusi :');
    MemoFinal_report.Lines.Add('');

          MemoFinal_report.Lines.Add(padr('-',25,'-')+CHR(9)+padr('-',25,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('JENIS',25,' ')+CHR(9)+padr('TGLTRANS',25,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(padr('-',25,'-')+CHR(9)+padr('-',25,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          dm.QFinal_Report_DSIT_POST.First;
          while not dm.QFinal_Report_DSIT_POST.Eof do begin
              //channel	        := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('Channel').AsString,10,' ') ;
              dist            := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('produk').AsString,25,' ') ;
              tgltrans	      := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('tgltrans').AsString,25,' ') ;
              lembar          := dm.QFinal_Report_DSIT_POST.FieldByName('LEMBAR').AsString;
              rpbayar	        := dm.QFinal_Report_DSIT_POST.FieldByName('RPBAYAR').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);
              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsFloat),20,' ');

              MemoFinal_report.Lines.Add( dist+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              dm.QFinal_Report_DSIT_POST.Next;
          end;


          MemoFinal_report.Lines.Add(padr('-',25,'-')+CHR(9)+padr('-',25,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('TOTAL :',25,' ')+CHR(9)+padr(' ',25,' ')+CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' ') );
          MemoFinal_report.Lines.Add(padr('-',25,'-')+CHR(9)+padr('-',25,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


end;

procedure TFutama.Final_report_DIST_POST;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('* Dan berikut adalah Summary Transaksi Postpaid Terpusat per distribusi :');
    MemoFinal_report.Lines.Add('');

     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('JENIS',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_DSIT_POST.Eof do begin
              jenis     := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('produk').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_DSIT_POST.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_DSIT_POST.Next;
          end;


    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
               MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


end;

procedure TFutama.Final_report_25;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('* Dan berikut adalah Summary Transaksi Postpaid Terpusat Pelunasan Legalisasi (Kd Gerak 25) per distribusi :');
    MemoFinal_report.Lines.Add('');

     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('JENIS',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_25.Eof do begin
              jenis     := PadR(dm.QFinal_Report_25.FieldByName('PRODUK').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_25.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_25.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_25.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_25.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_25.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_25.Next;
          end;


    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
               MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


end;


procedure TFutama.Final_report_25_anak;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Pelunasan Legalisasi (Kd Gerak 25)  :');
    MemoFinal_report.Lines.Add('');

     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('PRODUK',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_25_anak.Eof do begin
              jenis     := PadR(dm.QFinal_Report_25_anak.FieldByName('PRODUK').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_25_anak.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_25_anak.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_25_anak.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_25_anak.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_25_anak.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_25_anak.Next;
          end;


    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
    MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


end;

procedure TFutama.Final_report_DIST_POST_6;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Postpaid Terpusat per distribusi sesuai request, sbb :');
    MemoFinal_report.Lines.Add('');

    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('JENIS',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_DSIT_POST.Eof do begin
              jenis     := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('jenis').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_DSIT_POST.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_DSIT_POST.Next;
          end;


    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
               MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


end;


procedure TFutama.Final_report_DIST_PRE;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('** Dan berikut adalah Summary Transaksi Prepaid Terpusat per distribusi sesuai request, sbb :');
    MemoFinal_report.Lines.Add('');

      MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
      MemoFinal_report.Lines.Add(padr('JENIS',20,' ')+CHR(9)+padr('TGL_BAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
      MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_DSIT_POST.Eof do begin
              jenis     := PadR(dm.QFinal_Report_DSIT_POST.FieldByName('PRODUK').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_DSIT_POST.FieldByName('tglbayar').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_DSIT_POST.Next;
          end;


    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
    MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


end;


procedure TFutama.Final_report_DIST_POST_suspect5;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('');

    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('JENIS',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_DSIT_POST_suspect5.Eof do begin
              jenis     := PadR(dm.QFinal_Report_DSIT_POST_suspect5.FieldByName('jenis').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_DSIT_POST_suspect5.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_DSIT_POST_suspect5.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_DSIT_POST_suspect5.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST_suspect5.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_DSIT_POST_suspect5.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( jenis+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_DSIT_POST_suspect5.Next;
          end;


    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
               MemoFinal_report.Lines.Add( padr('TOTAL :',20,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
    MemoFinal_report.Lines.Add(padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

    MemoFinal_report.Lines.Add('');
        MemoFinal_report.Lines.Add('Demikian Informasi yang dapat kami sampaikan, atas perhatiannya kami ucapkan terima kasih. ');
    MemoFinal_report.Lines.Add('');


end;

procedure TFutama.Final_distribusi;
var
i : integer;
Clembar,Crpbayar :double  ;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar,kdpp,tgl_rekon,tglbayar :string;
header,tg1,tg2 :string;

  F: TIniFile;

begin

  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);


tg1 := formatdatetime('dd',date_trans_awal_dist.Date);
tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir_dist.Date);
    if date_trans_awal_DIST.Date <> date_trans_akhir_DIST.Date then begin
      header := 'Bersama ini kami kirimkan Report Transaksi PREPAID'+CBdist.Text+' tgl : ' +tg1 +' - '+tg2+' '+', sebagai berikut :';
    end else begin
      header := 'Bersama ini kami kirimkan Report Transaksi PREPAID '+CBdist.Text+' tgl : ' +tg2+' '+', sebagai berikut :';
    end;

        with dm.DBreport do begin
          Connected := false; // Close;
          try
              {
              Rev adis
              Params.Values['SERVER NAME'] := 'DPPOLAP';
              Params.Values['USER NAME'] := 'rekon';
              Params.Values['PASSWORD'] := 'rekon';
              }
              Params.Values['SERVER NAME'] := TNS;
              Params.Values['USER NAME'] := USER;
              Params.Values['PASSWORD'] := PASS;
              Connected := true;
          except
          end;
        end;
  if CBdist.ItemIndex = 0 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qfinal_Report_DISTJATIM.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.open;

      //Led_to_dist.Text := 'groupdatacentre@pln.co.id;juniardi@pln.co.id;iwan@pln.co.id;anton@pln.co.id;adcjatim@pln.co.id;'+
                           //'fakhrul.raji@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;nindita.sri@pln.co.id;arih.h.anwari@pln.co.id';
      //Led_cc_dist.Text := 'taufiq@pln.co.id;mudjiyatim@pln.co.id;suryono@pln.co.id;arfen.effendi@pln.co.id';
  end else if CBdist.ItemIndex = 1 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qfinal_Report_DISTKALTIM.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.open;
          Led_to_dist.Text := f.ReadString('INTERN','KALTIM','');
      //Led_to_dist.Text := 'groupdatacentre@pln.co.id;arfen.effendi@pln.co.id;fendra@pln.co.id;'+
                           //'fakhrul.raji@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;nindita.sri@pln.co.id;arih.h.anwari@pln.co.id';
      //Led_cc_dist.Text :='tjutjuK@pln.co.id;rully@pln.co.id;arfen.effendi@pln.co.id'
  end else if CBdist.ItemIndex = 2 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qfinal_Report_DISTLAMPUNG.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.open;
          Led_to_dist.Text := f.ReadString('INTERN','LAMPUNG','');
      //Led_to_dist.Text := 'groupdatacentre@pln.co.id;indarmi@pln.co.id;DI_Iwan@pln.co.id;arfen.effendi@pln.co.id;alitcobain@pln.co.id;ramli_rahman@pln.co.id;'+
                           //'fakhrul.raji@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;nindita.sri@pln.co.id;arih.h.anwari@pln.co.id';
      //Led_cc_dist.Text :='tjutjuK@pln.co.id;rully@pln.co.id;arfen.effendi@pln.co.id'

  end else if CBdist.ItemIndex = 3 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qfinal_Report_DISTNTT.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.open;
          Led_to_dist.Text := f.ReadString('INTERN','NTT','');
      //Led_to_dist.Text := 'groupdatacentre@pln.co.id;wawang.wiratama@yahoo.co.id;muniefbudiman@rocketmail.com;anang.taufiqi@pln.co.id;'+
                           //'fakhrul.raji@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;nindita.sri@pln.co.id;arih.h.anwari@pln.co.id';
      //Led_cc_dist.Text :='tjutjuK@pln.co.id;rully@pln.co.id;arfen.effendi@pln.co.id'
  end else if CBdist.ItemIndex = 4 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qfinal_Report_DISTSUMUT.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.open;
          Led_to_dist.Text := f.ReadString('INTERN','SUMUT','');
  end else if CBdist.ItemIndex = 5 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qfinal_Report_DISTSUMBAR.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.open;
          Led_to_dist.Text := f.ReadString('INTERN','SUMBAR','');
      //Led_to_dist.Text := 'groupdatacentre@pln.co.id;bramantiyo.adi@pln.co.id;arfen.effendi@pln.co.id;rekon.wilsu@pln.co.id;' +
                           //'fakhrul.raji@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;nindita.sri@pln.co.id;arih.h.anwari@pln.co.id';
      //Led_cc_dist.Text :='tjutjuK@pln.co.id;rully@pln.co.id;arfen.effendi@pln.co.id'

  end;
         Memo_FN_DIST.Clear;
         Memo_FN_DIST.Lines.Add('');
         Memo_FN_DIST.Lines.Add('Yth Bapak / Ibu,');
         //Memo_FN_DIST.Lines.Add('Bersama ini kami kirimkan summary data PLN Prepaid Terpusat tgl : ' +Formatdatetime('dd mmm yyyy',now)+', sebagai berikut :');
         Memo_FN_DIST.Lines.Add(header);
         Memo_FN_DIST.Lines.Add('');
         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-')+CHR(9)+padr('-',10,'-') +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         Memo_FN_DIST.Lines.Add(padr('Channel',10,' ')+CHR(9)+padr('Jenis',15,' ')+CHR(9)+padr('KDPP',15,' ')+CHR(9)+padr('Nama BANK',16,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  Lembar',10,' ')+CHR(9)+padL(' RPBayar',20,' ') );
         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

         while not dm.QFinal_Report_DIST.Eof do begin
            channel	  := PadR(dm.QFinal_Report_DIST.FieldByName('Channel').AsString,10,' ') ;
            jenis     := PadR(dm.QFinal_Report_DIST.FieldByName('jenis').AsString,15,' ') ;
            kode_bank	:= PadR(dm.QFinal_Report_DIST.FieldByName('kdpp').AsString,15,' ') ;
            nama_bank	:= PadR(dm.QFinal_Report_DIST.FieldByName('nama_bank').AsString,16,' ') ;
            tglbayar	:= PadR(dm.QFinal_Report_DIST.FieldByName('TGLBAYAR').AsString,10,' ');
            tgl_rekon	:= PadR(dm.QFinal_Report_DIST.FieldByName('tgl_rekon').AsString,10,' ') ;
            lembar    := dm.QFinal_Report_DIST.FieldByName('lembar').AsString;
            rpbayar   := dm.QFinal_Report_DIST.FieldByName('rpbayar').AsString;
            clembar   := clembar + StrToFloat(lembar);
            Crpbayar  := crpbayar+ StrToFloat(RPbayar);
            lembar    := PadL(formatfloat('#,##0',dm.QFinal_Report_DIST.FieldByName('lembar').AsFloat),10,' ') ;
            rpbayar	  := PadL(formatfloat('#,##0',dm.QFinal_Report_DIST.FieldByName('rpbayar').AsFloat),20,' ');
            Memo_FN_DIST.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tglbayar+CHR(9)+lembar+CHR(9)+rpbayar);
            dm.QFinal_Report_DIST.Next;
         end;

         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         Memo_FN_DIST.Lines.Add(padr('Total',10,' ')+CHR(9)+padr(' ',15,' ')+CHR(9)+padr(' ',15,' ')+CHR(9)+padr(' ',16,' ') +CHR(9)+padr(' ',10,' ')+CHR(9)+ padl(Formatfloat('#,##0',Clembar),10,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' ') );
         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-') +CHR(9)+padr('-',10,'-') +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

{         Memo_FN_DIST.Lines.Add(padr('-',120,'-'));
         Memo_FN_DIST.Lines.Add( Padr('Total',89,' ')+ padl(Formatfloat('#,##0',Clembar),10,' ')+padl(formatfloat('#,###0',Crpbayar),20,' '));
         Memo_FN_DIST.Lines.Add(padr('-',120,'-'));
}
         Memo_FN_DIST.Lines.Add('');
         Memo_FN_DIST.Lines.Add('Demikian informasi ini kami sampaikan, atas perhatiannya kami ucapkan terima kasih. ');
         Memo_FN_DIST.Lines.Add('');
end;


procedure TFutama.konfirmasi_distribusi;
var
i : integer;
Clembar,Crpbayar :double  ;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar,kdpp,tgl_rekon,tglbayar :string;
tg1,tg2,header:string;
begin
        with dm.DBreport do begin
          Connected := false; // Close;
          try
              {
              Rev adis
              Params.Values['SERVER NAME'] := 'DPPOLAP';
              Params.Values['USER NAME'] := 'rekon';
              Params.Values['PASSWORD'] := 'rekon51';
              }
              Params.Values['SERVER NAME'] := TNS;
              Params.Values['USER NAME'] := USER;
              Params.Values['PASSWORD'] := PASS;
              Connected := true;
          except
          end;
        end;
tg1 := formatdatetime('dd',date_trans_awal_dist.Date);
tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir_dist.Date);
    if date_trans_awal_DIST.Date <> date_trans_akhir_DIST.Date then begin
      header := 'Bersama ini kami kirimkan summary data PLN Prepaid '+CBdist.Text+' tgl :' +tg1 +' - '+tg2+' '+', sebagai berikut :';
    end else begin
      header := 'Bersama ini kami kirimkan summary data PLN Prepaid '+CBdist.Text+' tgl : ' +tg2+' '+', sebagai berikut :';
    end;

  if (CBdist.ItemIndex = -1)or(CBChannel_DIST.ItemIndex=-1)  then begin
    ShowMessage('Pilih DISTRIBUSI  / Channel');
  end else begin
  if CBdist.ItemIndex = 0 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qkonfirmasi_switching_DIST_JATIM.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.ParamByName('channel').AsString := CBChannel_DIST.Text;
          dm.QFinal_Report_DIST.open;
  end else if CBdist.ItemIndex = 1 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qkonfirmasi_switching_DIST_KALTIM.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.ParamByName('channel').AsString := CBChannel_DIST.Text;
          dm.QFinal_Report_DIST.open;
  end else if CBdist.ItemIndex = 2 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qkonfirmasi_switching_DIST_LAMPUNG.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.ParamByName('channel').AsString := CBChannel_DIST.Text;
          dm.QFinal_Report_DIST.open;
  end else if CBdist.ItemIndex = 3 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qkonfirmasi_switching_DIST_NTT.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.ParamByName('channel').AsString := CBChannel_DIST.Text;
          dm.QFinal_Report_DIST.open;
  end else if CBdist.ItemIndex = 4 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qkonfirmasi_switching_DIST_SUMUT.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.ParamByName('channel').AsString := CBChannel_DIST.Text;
          dm.QFinal_Report_DIST.open
  end else if CBdist.ItemIndex = 5 then begin
          dm.QFinal_Report_DIST.Close;
          dm.QFinal_Report_DIST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qkonfirmasi_switching_DIST_SUMBAR.sql'));
          dm.QFinal_Report_DIST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal_dist.Date);
          dm.QFinal_Report_DIST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir_dist.Date);
          dm.QFinal_Report_DIST.ParamByName('channel').AsString := CBChannel_DIST.Text;
          dm.QFinal_Report_DIST.open
  end;
         Memo_FN_DIST.Clear;
         Memo_FN_DIST.Lines.Add('');
         Memo_FN_DIST.Lines.Add('Yth Bapak / Ibu,');
         //Memo_FN_DIST.Lines.Add('Bersama ini kami kirimkan summary data PLN Prepaid Terpusat tgl : ' +Formatdatetime('dd mmm yyyy',now)+', sebagai berikut :');
         Memo_FN_DIST.Lines.Add(header);
         Memo_FN_DIST.Lines.Add('');
         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-')+CHR(9)+padr('-',10,'-') +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         Memo_FN_DIST.Lines.Add(padr('Channel',10,' ')+CHR(9)+padr('Jenis',15,' ')+CHR(9)+padr('KDPP',15,' ')+CHR(9)+padr('Nama BANK',16,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  Lembar',10,' ')+CHR(9)+padL(' RPBayar',20,' ') );
         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

         while not dm.QFinal_Report_DIST.Eof do begin
            channel	  := PadR(dm.QFinal_Report_DIST.FieldByName('Channel').AsString,10,' ') ;
            jenis     := PadR(dm.QFinal_Report_DIST.FieldByName('jenis').AsString,15,' ') ;
            kode_bank	:= PadR(dm.QFinal_Report_DIST.FieldByName('kdpp').AsString,15,' ') ;
            nama_bank	:= PadR(dm.QFinal_Report_DIST.FieldByName('nama_bank').AsString,16,' ') ;
            tglbayar	:= PadR(dm.QFinal_Report_DIST.FieldByName('TGLBAYAR').AsString,10,' ');
            tgl_rekon	:= PadR(dm.QFinal_Report_DIST.FieldByName('tgl_rekon').AsString,10,' ') ;
            lembar    := dm.QFinal_Report_DIST.FieldByName('lembar').AsString;
            rpbayar   := dm.QFinal_Report_DIST.FieldByName('rpbayar').AsString;
            clembar   := clembar + StrToFloat(lembar);
            Crpbayar  := crpbayar+ StrToFloat(RPbayar);
            lembar    := PadL(formatfloat('#,##0',dm.QFinal_Report_DIST.FieldByName('lembar').AsFloat),10,' ') ;
            rpbayar	  := PadL(formatfloat('#,##0',dm.QFinal_Report_DIST.FieldByName('rpbayar').AsFloat),20,' ');
            Memo_FN_DIST.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tglbayar+CHR(9)+lembar+CHR(9)+rpbayar);
            dm.QFinal_Report_DIST.Next;
         end;


         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-')  +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         Memo_FN_DIST.Lines.Add(padr('Total',10,' ')+CHR(9)+padr(' ',15,' ')+CHR(9)+padr(' ',15,' ')+CHR(9)+padr(' ',16,' ')+CHR(9)+padL('-',10,'-')+CHR(9)+ padl(Formatfloat('#,##0',Clembar),10,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' ') );
         Memo_FN_DIST.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',16,'-')  +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         Memo_FN_DIST.Lines.Add('');
         Memo_FN_DIST.Lines.Add('Agar kiranya '+CBChannel_DIST.Text+' juga dapat mengirimkan rekap summary kepada kami untuk');
         Memo_FN_DIST.Lines.Add('dapat kami komparasikan.');
         Memo_FN_DIST.Lines.Add('Atas perhatiannya kami menyampaikan terima kasih. ');
         Memo_FN_DIST.Lines.Add('');
end;

end;

procedure TFutama.GetSettings;
var
  ini : TIniFile;
begin
  Ini := TIniFile.Create(ChangeFileExt(Application.ExeName,'.ini'));
  try
    ledHost.Text := ini.ReadString('SMTP','Host','');

    ledFrom.Text := ini.ReadString('MAIL','From','');
    ledTo.Text := ini.ReadString('MAIL','To','');
    ledCC.Text := ini.ReadString('MAIL','CC','');
  finally
    ini.Free;
  end;
end;

procedure TFutama.Final_report_suspect_5;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('** Tambahan Suspect 5  ( settlement h2h_batal (hasil rekon selisih dengan bank) yang tidak dikirim ke unit ) :');
    MemoFinal_report.Lines.Add('');

     MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('CHANNEL',10,' ')+CHR(9)+padr('JENIS',10,' ')+CHR(9)+padr('KODE_BANK',12,' ')+CHR(9)+padr('NAMA_BANK',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_suspect_5.Eof do begin
              channel	  := PadR(dm.QFinal_Report_suspect_5.FieldByName('Channel').AsString,10,' ') ;
              jenis     := PadR(dm.QFinal_Report_suspect_5.FieldByName('jenis').AsString,10,' ') ;
              kode_bank	:= PadR(dm.QFinal_Report_suspect_5.FieldByName('kode_bank').AsString,12,' ') ;
              nama_bank	:= PadR(dm.QFinal_Report_suspect_5.FieldByName('nama_bank').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_suspect_5.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_suspect_5.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_suspect_5.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_suspect_5.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_suspect_5.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_suspect_5.Next;
          end;

    {
    clembar  :=  dm.QFinal_Report_suspect_5_count.fieldbyname('lembar').AsFloat;
    Crpbayar :=  dm.QFinal_Report_suspect_5_count.fieldbyname('rpbayar').AsFloat;
    }


          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
               MemoFinal_report.Lines.Add( padr('TOTAL :',10,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',12,' ')+CHR(9)+padr(' ',20,' ')+CHR(9)+padr(' ',10,' ')+ chr(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

end;


procedure TFutama.Final_report_suspect_6;
var
i : integer;
clembar,CRPbayar : double;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string;
begin

clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('*** Tambahan Suspect 6 settlement Post ( PT POS )yang tidak dikirim ke unit  :');
    MemoFinal_report.Lines.Add('');

     MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('CHANNEL',10,' ')+CHR(9)+padr('JENIS',10,' ')+CHR(9)+padr('KODE_BANK',12,' ')+CHR(9)+padr('NAMA_BANK',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_suspect_6.Eof do begin
              channel	  := PadR(dm.QFinal_Report_suspect_6.FieldByName('Channel').AsString,10,' ') ;
              jenis     := PadR(dm.QFinal_Report_suspect_6.FieldByName('jenis').AsString,10,' ') ;
              kode_bank	:= PadR(dm.QFinal_Report_suspect_6.FieldByName('kode_bank').AsString,12,' ') ;
              nama_bank	:= PadR(dm.QFinal_Report_suspect_6.FieldByName('nama_bank').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_suspect_6.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_suspect_6.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_suspect_6.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_suspect_6.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_suspect_6.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_suspect_6.Next;
          end;
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
               MemoFinal_report.Lines.Add( padr('TOTAL :',10,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',12,' ')+CHR(9)+padr(' ',20,' ')+CHR(9)+padr(' ',10,' ')+ chr(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


clembar :=0;
crpbayar :=0;
    MemoFinal_report.Lines.Add('');
    MemoFinal_report.Lines.Add('**** Tambahan Suspect 6 settlement Post ( BNI )yang tidak dikirim ke unit  :');
    MemoFinal_report.Lines.Add('');

     MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
     MemoFinal_report.Lines.Add(padr('CHANNEL',10,' ')+CHR(9)+padr('JENIS',10,' ')+CHR(9)+padr('KODE_BANK',12,' ')+CHR(9)+padr('NAMA_BANK',20,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
     MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report_suspect_6_bni.Eof do begin
              channel	  := PadR(dm.QFinal_Report_suspect_6_bni.FieldByName('Channel').AsString,10,' ') ;
              jenis     := PadR(dm.QFinal_Report_suspect_6_bni.FieldByName('jenis').AsString,10,' ') ;
              kode_bank	:= PadR(dm.QFinal_Report_suspect_6_bni.FieldByName('kode_bank').AsString,12,' ') ;
              nama_bank	:= PadR(dm.QFinal_Report_suspect_6_bni.FieldByName('nama_bank').AsString,20,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report_suspect_6_bni.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report_suspect_6_bni.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report_suspect_6_bni.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report_suspect_6_bni.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report_suspect_6_bni.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //clembar   := StrToFloat(lembar)+ StrToFloat(RPbayar);
              dm.QFinal_Report_suspect_6_bni.Next;
          end;
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
               MemoFinal_report.Lines.Add( padr('TOTAL :',10,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',12,' ')+CHR(9)+padr(' ',20,' ')+CHR(9)+padr(' ',10,' ')+ chr(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',20,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


end;

procedure TFutama.Qfinal_Pos;
var
i : integer;
clembar,CRPbayar : double;
dist,channel,jenis,kode_bank,nama_bank,nama_transaksi,tgltrans,suspect,lembar,rpbayar,tglbayar,tgl_rekon :string;
tg1,tg2,header :string;
begin

    tg1 := formatdatetime('dd',date_trans_awal.Date);
    tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir.Date);
    if date_trans_awal.Date <> date_trans_akhir.Date then begin
      header := 'Bersama ini kami kirimkan Report Transaksi '+ Rproduk.Items[Rproduk.itemindex]+' '+'Terpusat per SC-CA tgl : ' +tg1 +' - '+tg2+' '+', sebagai berikut :';
    end else begin
      header := 'Bersama ini kami kirimkan Report Transaksi '+ Rproduk.Items[Rproduk.itemindex]+' '+ ' Terpusat per SC-CA tgl  : ' +tg2+' '+', sebagai berikut :';
    end;

clembar  := 0;
crpbayar := 0;

      if Rproduk.ItemIndex =0 then begin {postpaid}
           MemoFinal_report.Clear;
           MemoFinal_report.Lines.Add('');
           MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
           MemoFinal_report.Lines.Add(header);
           MemoFinal_report.Lines.Add('');
           {MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
           MemoFinal_report.Lines.Add(padr('CHANNEL',10,' ')+CHR(9)+padr('JENIS',10,' ')+CHR(9)+padr('KODE_BANK',12,' ')+CHR(9)+padr('NAMA_BANK',30,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
           MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
           }
          //revisi adis TRE
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          //prepiad
          while not dm.QFinal_Report.Eof do begin
              channel	  := PadR(dm.QFinal_Report.FieldByName('PRODUK').AsString,20,' ') ;
              jenis     := PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,9,' ') ;
              kode_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
              nama_bank	:= PadR(dm.QFinal_Report.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report.FieldByName('tgltrans').AsString,10,' ') ;
              //suspect 	:= PadR(dm.QFinal_Report.FieldByName('suspect').AsString,11,' ') ;
              lembar    := dm.QFinal_Report.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              dm.QFinal_Report.Next;
          end;
         //Rev adis total
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );

      end else if Rproduk.ItemIndex = 1 then begin  {prepaid}

           clembar  := 0;
           crpbayar := 0;

           MemoFinal_report.Clear;
           MemoFinal_report.Lines.Add('');
           MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
           MemoFinal_report.Lines.Add(header);
           MemoFinal_report.Lines.Add('');

           //Rev Adis
           {MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
           MemoFinal_report.Lines.Add(padr('Channel',10,' ')+CHR(9)+padr('Jenis',12,' ')+CHR(9)+padr('KODE_BANK',10,' ')+CHR(9)+padr('Nama BANK',30,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  Lembar',10,' ')+CHR(9)+padL(' RPBayar',20,' ') );
           MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
           }

           MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
           MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
           MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );

           while not dm.QFinal_Report.Eof do begin
                  channel	  := PadR(dm.QFinal_Report.FieldByName('PRODUK').AsString,20,' ') ;
                  jenis     := PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,9,' ') ;
                  kode_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
                  nama_bank	:= PadR(dm.QFinal_Report.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
                  tgltrans	:= PadR(dm.QFinal_Report.FieldByName('tglbayar').AsString,10,' ') ;
                  //suspect 	:= PadR(dm.QFinal_Report.FieldByName('suspect').AsString,11,' ') ;
                  lembar    := dm.QFinal_Report.FieldByName('lembar').AsString;
                  rpbayar   := dm.QFinal_Report.FieldByName('rpbayar').AsString;

                  clembar   := clembar + StrToFloat(lembar);
                  Crpbayar  := crpbayar+ StrToFloat(RPbayar);

                  lembar    := PadL(Formatfloat('#,##0',dm.QFinal_Report.FieldByName('lembar').Asfloat),10,' ') ;
                  rpbayar	  := PadL(Formatfloat('#,##0',dm.QFinal_Report.FieldByName('rpbayar').AsFloat),20,' ');

                  MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
                  dm.QFinal_Report.Next;
           end;

           //Rev adis total
            MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
            MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
            MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );

           {MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
           MemoFinal_report.Lines.Add( Padr('Total :',10,' ')+CHR(9)+padr(' ',12,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',30,' ') +CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',Clembar),10,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
           MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
           }
      end else begin {nontaglis}
          MemoFinal_report.Clear;
          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
          MemoFinal_report.Lines.Add(header);
          MemoFinal_report.Lines.Add('');
          //Rev adis
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
          
        while not dm.QFinal_Report.Eof do begin
              channel	  := PadR(dm.QFinal_Report.FieldByName('PRODUK').AsString,20,' ') ;
              jenis     := PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,9,' ') ;
              kode_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
              nama_bank	:= PadR(dm.QFinal_Report.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report.FieldByName('tglbayar').AsString,10,' ') ;
              //suspect 	:= PadR(dm.QFinal_Report.FieldByName('suspect').AsString,11,' ') ;
              lembar    := dm.QFinal_Report.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar          := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('LEMBAR').AsFloat),11,' ') ;
              rpbayar	        := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('RPBAYAR').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              dm.QFinal_Report.Next;
        end;

        //Rev adis total
        MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
        MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
        MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );

      end;
       {
        MemoFinal_report.Lines.Add('');
        MemoFinal_report.Lines.Add('Demikian Informasi yang dapat kami sampaikan,');
        MemoFinal_report.Lines.Add('Atas perhatiannya kami ucapkan terima kasih. ');
        MemoFinal_report.Lines.Add('');
        }
end;

//rev adis h2h
procedure TFutama.Qfinal_Pos_H2H;
var
i : integer;
clembar,CRPbayar : double;
dist,channel,jenis,kode_bank,nama_bank,nama_transaksi,tgltrans,suspect,lembar,rpbayar,tglbayar,tgl_rekon :string;
tg1,tg2,header :string;
begin

    tg1 := formatdatetime('dd',date_trans_awal.Date);
    tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir.Date);
    if date_trans_awal.Date <> date_trans_akhir.Date then begin
      header := 'Bersama ini kami kirimkan Report Transaksi '+ Rproduk.Items[Rproduk.itemindex]+' '+'Terpusat per CA tgl : ' +tg1 +' - '+tg2+' '+', sebagai berikut :';
    end else begin
      header := 'Bersama ini kami kirimkan Report Transaksi '+ Rproduk.Items[Rproduk.itemindex]+' '+ ' Terpusat per CA tgl  : ' +tg2+' '+', sebagai berikut :';
    end;

clembar  := 0;
crpbayar := 0;

      if Rproduk.ItemIndex =0 then begin {postpaid}
           MemoFinal_report.Clear;
           MemoFinal_report.Lines.Add('');
           MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
           MemoFinal_report.Lines.Add(header);
           MemoFinal_report.Lines.Add('');
           // rev adis h2h tanpa col chanel
           MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
           MemoFinal_report.Lines.Add({padr('CHANNEL',10,' ')+CHR(9)+}padr('JENIS',10,' ')+CHR(9)+padr('KODE_BANK',12,' ')+CHR(9)+padr('NAMA_BANK',30,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
           MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          while not dm.QFinal_Report.Eof do begin
              //channel	  := PadR(dm.QFinal_Report.FieldByName('Channel').AsString,10,' ') ;
              jenis     := PadR(dm.QFinal_Report.FieldByName('jenis').AsString,10,' ') ;
              kode_bank	:= PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,12,' ') ;
              nama_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
              tgltrans	:= PadR(dm.QFinal_Report.FieldByName('tgltrans').AsString,9,' ') ;
              lembar    := dm.QFinal_Report.FieldByName('lembar').AsString;
              rpbayar   := dm.QFinal_Report.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( {channel+CHR(9)+}jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              dm.QFinal_Report.Next;
          end;
          MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add( padr('TOTAL :',10,' ')+{CHR(9)+padr(' ',10,' ')+}CHR(9)+padr(' ',12,' ')+CHR(9)+padr(' ',30,' ')+CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
          MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

      end else if Rproduk.ItemIndex = 1 then begin  {prepaid}

           clembar  := 0;
           crpbayar := 0;
          
           MemoFinal_report.Clear;
           MemoFinal_report.Lines.Add('');
           MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
           MemoFinal_report.Lines.Add(header);
           MemoFinal_report.Lines.Add('');

           // rev adis h2h tanpa col chanel
           MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
           MemoFinal_report.Lines.Add({padr('Channel',10,' ')+CHR(9)+}padr('JENIS',12,' ')+CHR(9)+padr('KODE_BANK',10,' ')+CHR(9)+padr('NAMA BANK',30,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  LEMBAR',10,' ')+CHR(9)+padL(' RPBAYAR',20,' ') );
           MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

           while not dm.QFinal_Report.Eof do begin
                  //channel	  := PadR(dm.QFinal_Report.FieldByName('Channel').AsString,10,' ') ;
                  jenis     := PadR(dm.QFinal_Report.FieldByName('jenis').AsString,12,' ') ;
                  kode_bank	:= PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,10,' ') ;
                  nama_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
                  tglbayar	:= PadR(dm.QFinal_Report.FieldByName('TGLBAYAR').AsString,10,' ');
                  tgl_rekon	:= PadR(dm.QFinal_Report.FieldByName('tgl_rekon').AsString,10,' ') ;
                  lembar    := dm.QFinal_Report.FieldByName('lembar').AsString;
                  rpbayar   := dm.QFinal_Report.FieldByName('rpbayar').AsString;

                  clembar   := clembar + StrToFloat(lembar);
                  Crpbayar  := crpbayar+ StrToFloat(RPbayar);

                  lembar    := PadL(Formatfloat('#,##0',dm.QFinal_Report.FieldByName('lembar').Asfloat),10,' ') ;
                  rpbayar	  := PadL(Formatfloat('#,##0',dm.QFinal_Report.FieldByName('rpbayar').AsFloat),20,' ');

                  MemoFinal_report.Lines.Add( {channel+CHR(9)+}jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tglbayar+CHR(9)+lembar+CHR(9)+rpbayar);
                  dm.QFinal_Report.Next;
           end;

           MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
           MemoFinal_report.Lines.Add( Padr('Total :',10,' ')+{CHR(9)+padr(' ',12,' ')+}CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',30,' ') +CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',Clembar),10,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
           MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',12,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );

      end else begin {nontaglis}
          MemoFinal_report.Clear;
          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('Yth Bapak/ Ibu/ Rekans...');
          MemoFinal_report.Lines.Add(header);
          MemoFinal_report.Lines.Add('');
          // rev adis h2h tanpa col chanel dan penambahan colom kode bank
          //MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',20,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          //MemoFinal_report.Lines.Add({padr('CHANNEL',10,' ')+CHR(9)+}padr('JENIS',20,' ')+CHR(9)+padr('NAMA_BANK',30,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          //MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',20,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

          MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add({padr('CHANNEL',10,' ')+CHR(9)+}padr('JENIS',10,' ')+CHR(9)+padr('KODE_BANK',12,' ')+CHR(9)+padr('NAMA_BANK',30,' ')+CHR(9)+padr('TGL_TRANS',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
          MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );

        while not dm.QFinal_Report.Eof do begin
              //channel	        := PadR(dm.QFinal_Report.FieldByName('Channel').AsString,10,' ') ;
              jenis           := PadR(dm.QFinal_Report.FieldByName('jenis').AsString,12,' ') ;
              kode_bank	      := PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,10,' ') ;
              nama_bank	      := PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,30,' ') ;
              tgltrans	      := PadR(dm.Qfinal_report.FieldByName('tglbayar').AsString,9,' ') ;
              lembar          := dm.QFinal_Report.FieldByName('lembar').AsString;
              rpbayar         := dm.QFinal_Report.FieldByName('rpbayar').AsString;

              clembar         := clembar + StrToFloat(lembar);
              Crpbayar        := crpbayar+ StrToFloat(RPbayar);

              lembar          := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('LEMBAR').AsFloat),11,' ') ;
              rpbayar	        := PadL(FormatFloat('#,##0',dm.QFinal_Report.FieldByName('RPBAYAR').AsFloat),20,' ');
              //rev adis  tambah colom kode bank
              //MemoFinal_report.Lines.Add( {channel+CHR(9)+}jenis+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              //MemoFinal_report.Lines.Add({padr('Channel',10,' ')+CHR(9)+}padr('JENIS',12,' ')+CHR(9)+padr('KODE_BANK',10,' ')+CHR(9)+padr('NAMA BANK',30,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  LEMBAR',10,' ')+CHR(9)+padL(' RPBAYAR',20,' ') );
              MemoFinal_report.Lines.Add( {channel+CHR(9)+}jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+CHR(9)+rpbayar);
              dm.QFinal_Report.Next;
        end;
        MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
        MemoFinal_report.Lines.Add( padr('TOTAL :',10,' ')+{CHR(9)+padr(' ',10,' ')+}CHR(9)+padr(' ',12,' ')+CHR(9)+padr(' ',30,' ')+CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
        MemoFinal_report.Lines.Add({padr('-',10,'-')+CHR(9)+}padr('-',10,'-')+CHR(9)+padr('-',12,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );


      end;
       {
        MemoFinal_report.Lines.Add('');
        MemoFinal_report.Lines.Add('Demikian Informasi yang dapat kami sampaikan,');
        MemoFinal_report.Lines.Add('Atas perhatiannya kami ucapkan terima kasih. ');
        MemoFinal_report.Lines.Add('');
        }
end;



procedure TFutama.Insert_Report_Post(channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar :string);
begin

    try
      dm.DBreport.Connected := true;
      dm.DBreport.StartTransaction;
    except
      on E:Exception do begin
      end;
    end;

    with dm.Qinsert_post do begin
        Close;
        SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qinsert_Post.sql'));
        parambyname('channel').asstring   := channel ;
        parambyname('jenis').asstring 	  := jenis ;
        parambyname('kode_bank').asstring := kode_bank ;
        parambyname('nama_bank').asstring := nama_bank ;
        parambyname('tgltrans').asstring  := tgltrans;
        parambyname('suspect').AsString   := suspect;
        parambyname('lembar').AsString    := lembar;
        parambyname('rpbayar').AsString   := rpbayar;
        try
        ExecSQL;
        except
            SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qupdate_Post.sql'));
            parambyname('channel').asstring   := channel ;
            parambyname('jenis').asstring 	  := jenis ;
            parambyname('kode_bank').asstring := kode_bank ;
            parambyname('nama_bank').asstring := nama_bank ;
            parambyname('tgltrans').asstring  := tgltrans;
            parambyname('suspect').AsString   := suspect;
            parambyname('lembar').AsString    := lembar;
            parambyname('rpbayar').AsString   := rpbayar ;
        end;
    end;

    try
      dm.DBreport.Commit;
    except
      on E:Exception do begin
      end;
    end;
end;

procedure TFutama.Insert_Report_Pre(channel,jenis,KDPP,nama_bank,TGL_REKON,suspect,lembar,rpbayar :string);
begin

    try
      dm.DBreport.Connected := true;
      dm.DBreport.StartTransaction;
    except
      on E:Exception do begin
      end;
    end;

    with dm.Qinsert_post do begin
        Close;
        SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qinsert_Post.sql'));
        parambyname('channel').asstring   := channel ;
        parambyname('jenis').asstring 	  := jenis ;
        parambyname('kode_bank').asstring := kdpp ;
        parambyname('nama_bank').asstring := nama_bank ;
        parambyname('tgltrans').asstring  := tgl_rekon;
        parambyname('suspect').AsString   := suspect;
        parambyname('lembar').AsString    := lembar;
        parambyname('rpbayar').AsString   := rpbayar ;

        try
        ExecSQL;
        except
            SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/Qupdate_post.sql'));
            parambyname('channel').asstring   := channel ;
            parambyname('jenis').asstring 	  := jenis ;
            parambyname('kode_bank').asstring := kdpp ;
            parambyname('nama_bank').asstring := nama_bank ;
            parambyname('tgltrans').asstring  := tgl_rekon;
            parambyname('suspect').AsString   := suspect;
            parambyname('lembar').AsString    := lembar;
            parambyname('rpbayar').AsString   := rpbayar ;
        end;
    end;

    try
      dm.DBreport.Commit;
    except
      on E:Exception do begin
      end;
    end;

end;

procedure TFutama.B1Click(Sender: TObject);
  var
  F: TIniFile;
  intern,cc :string;
  tg1,tg2,header,date :string;
  count:integer;
begin

  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
  intern := f.ReadString('INTERN','PUSAT','');
  cc := f.ReadString('CC','PUSAT','');

    tg1 := formatdatetime('dd',date_trans_awal.Date);
    tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir.Date);


  if Rproduk.ItemIndex = -1 then
        Showmessage('Produk Harus DiPilih.')
  else begin
      if date_trans_awal.Date <> date_trans_akhir.Date then begin
        header := 'Bersama ini kami kirimkan Report Transaksi' + Rproduk.Items[Rproduk.itemindex]+' '+ 'Terpusat tgl : ' +tg1 +' - '+tg2+' '+', sebagai berikut :';
      end else begin
        header := 'Bersama ini kami kirimkan Report Transaksi '+ Rproduk.Items[Rproduk.itemindex]+' '+ 'Terpusat tgl : ' +tg2+' '+', sebagai berikut :';
      end;
      if rproduk.ItemIndex = 0 then begin  {Interen - Postpaid}
           {
          date := FormatDateTime('yyyymmdd',now);
          dm.qrekap_rekon.SQL.Text := 'select * from rekon.rekap_rekon '+
                                      'where tglrekon=:tgl and produk=:produk ';
          dm.qrekap_rekon.ParamByName('tgl').AsString := date;
          dm.qrekap_rekon.ParamByName('produk').AsString := '501';
          dm.qrekap_rekon.Open;
          count_rekap := dm.qrekap_rekon.RecordCount;

         
          if count_rekap = 0 then begin

            ShowMessage('Untuk Mengerjakan Final Report Postpaid'+#13+'Rekapitulasi Rekon Harus Di Aprrove Oleh Atasan !!');
            btnSendMail.Enabled := false;
            MemoFinal_report.Clear;
            ledTo.Clear;
            ledCC.Clear;
            ledSubject.Clear;
            exit;

          end else begin
          }
              btnSendMail.Enabled := true;
              dm.QFinal_Report.Close;
              //rev adis TRE colom chanel dihilangkan h2h
              //dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST.sql'));
              dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_H2H.sql'));
              dm.QFinal_Report.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
              dm.QFinal_Report.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
              dm.QFinal_Report.open;

              dm.QFinal_Report_DSIT_POST.Close;
              dm.QFinal_Report_DSIT_POST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_DIST.sql'));
              dm.QFinal_Report_DSIT_POST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
              dm.QFinal_Report_DSIT_POST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
              dm.QFinal_Report_DSIT_POST.open;


              dm.QFinal_Report_25.Close;
              dm.QFinal_Report_25.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_POST_25.sql'));
              dm.QFinal_Report_25.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
              dm.QFinal_Report_25.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
              dm.QFinal_Report_25.open;

              //rev adis
              //Qfinal_Pos;
              Qfinal_Pos_H2H;
              Final_report_DIST_POST;
              Final_report_25;
         // end;

          if date_trans_awal.Date <> date_trans_akhir.Date then begin
            ledSubject.Text := 'P2APST - REPORT POSTPAID TERPUSAT' + CBdist.Text+#32+tg1 +' - '+tg2;
           end else begin
            ledSubject.Text := 'P2APST - REPORT POSTPAID TERPUSAT ' + tg2+#32;
          end;

          MemoFinal_report.Lines.Add('');
          MemoFinal_report.Lines.Add('Demikian Informasi yang dapat kami sampaikan, atas perhatiannya kami ucapkan terima kasih. ');
          MemoFinal_report.Lines.Add('');

      end else if rproduk.ItemIndex = 1 then begin   {Interen - Prepiad}
            {
          date := FormatDateTime('yyyymmdd',now);
          dm.qrekap_rekon.SQL.Text := 'select * from rekon.rekap_rekon '+
                                      'where tglrekon=:tgl and produk=:produk ';
          dm.qrekap_rekon.ParamByName('tgl').AsString := date;
          dm.qrekap_rekon.ParamByName('produk').AsString := '502';
          dm.qrekap_rekon.Open;
          count_rekap := dm.qrekap_rekon.RecordCount;

          if count_rekap = 0 then begin
            ShowMessage('Untuk Mengerjakan Final Report Prepaid'+#13+'Rekapitulasi Rekon Harus Di Aprrove Oleh Atasan !!');
            btnSendMail.Enabled := false;
            MemoFinal_report.Clear;
            ledTo.Clear;
            ledCC.Clear;
            ledSubject.Clear;
            exit;
          end else begin
          }
              btnSendMail.Enabled := true;
              dm.QFinal_Report.Close;
              //rev adis TRE colom chanel dihilangkan h2h
              //dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_PRE.sql'));
              dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_PRE_H2H.sql'));
              dm.QFinal_Report.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
              dm.QFinal_Report.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
              dm.QFinal_Report.open;

              dm.QFinal_Report_DSIT_POST.Close;
              dm.QFinal_Report_DSIT_POST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_PRE_DIST.sql'));
              dm.QFinal_Report_DSIT_POST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
              dm.QFinal_Report_DSIT_POST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
              dm.QFinal_Report_DSIT_POST.open;

              //rev adis
              //Qfinal_Pos;
              Qfinal_Pos_H2H;
              Final_report_DIST_PRE;

              if date_trans_awal.Date <> date_trans_akhir.Date then begin
                ledSubject.Text := 'P2APST - REPORT PREPAID TERPUSAT ' + CBdist.Text+#32+tg1 +' - '+tg2;
              end else begin
                ledSubject.Text := 'P2APST - REPORT PREPAID TERPUSAT ' + tg2+#32;
              end;

              MemoFinal_report.Lines.Add('');
              MemoFinal_report.Lines.Add('Demikian Informasi yang dapat kami sampaikan, atas perhatiannya kami ucapkan terima kasih. ');
              MemoFinal_report.Lines.Add('');
          //end;

      end else begin   {NTLS - Prepiad}
      {
          date := FormatDateTime('yyyymmdd',now);
          dm.qrekap_rekon.SQL.Text := 'select * from rekon.rekap_rekon '+
                                      'where tglrekon=:tgl and produk=:produk ';
          dm.qrekap_rekon.ParamByName('tgl').AsString := date;
          dm.qrekap_rekon.ParamByName('produk').AsString := '504';
          dm.qrekap_rekon.Open;
          count_rekap := dm.qrekap_rekon.RecordCount;

          if count_rekap = 0 then begin
            ShowMessage('Untuk Mengerjakan Final Report Nontaglis'+#13+'Rekapitulasi Rekon Harus Di Aprrove Oleh Atasan !!');
            btnSendMail.Enabled := false;
            MemoFinal_report.Clear;
            ledTo.Clear;
            ledCC.Clear;
            ledSubject.Clear;
            exit;
          end else begin
          }
              btnSendMail.Enabled := true;
              dm.QFinal_Report.Close;
              //rev adis TRE colom chanel dihilangkan h2h
              //dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_NTLS.sql'));
              dm.QFinal_Report.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_NTLS_H2H.sql'));
              dm.QFinal_Report.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
              dm.QFinal_Report.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
              dm.QFinal_Report.open;

              dm.QFinal_Report_DSIT_POST.Close;
              dm.QFinal_Report_DSIT_POST.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QFINAL_REPORT_NTLS_DIST.sql'));
              dm.QFinal_Report_DSIT_POST.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
              dm.QFinal_Report_DSIT_POST.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
              dm.QFinal_Report_DSIT_POST.open;

              //rev adis
              //Qfinal_Pos;
              Qfinal_Pos_H2H;
              Final_report_DIST_NTLS;

              if date_trans_awal.Date <> date_trans_akhir.Date then begin
                ledSubject.Text := 'P2APST - NONTAGLIS TERPUSAT TANGGAL : ' + tg1 +' - '+tg2;
              end else begin
                ledSubject.Text := 'P2APST - NONTAGLIS TERPUSAT TANGGAL : ' + tg2;
              end;
            MemoFinal_report.Lines.Add('');
            MemoFinal_report.Lines.Add('Demikian Informasi yang dapat kami sampaikan, atas perhatiannya kami ucapkan terima kasih. ');
            MemoFinal_report.Lines.Add('');
       // end;

      end;
ledTo.Text := intern;
ledCC.text := cc;
  end;
end;


procedure TFutama.FormCreate(Sender: TObject);
var
exename,version,duser,dpass,DUSERSIPM,DPASSSIPM,DUSERLOG,DPASSLOG,vdb : String;
F :Tinifile;
jumlahsw,i:Integer;
begin


  FAppDir := ExtractFilePath(Application.ExeName);
  FConfigFile := ExpandFileName(FAppDir + '\email_report.ini');
  //showmessage(FConfigFile);
  F := TIniFile.Create(FConfigFile);
  TNS         := F.ReadString('ORACLE', 'TNSREKON', '');
  //TNSSIPM    := F.ReadString('ORACLE', 'TNSSIPM', '');
  //TNSLOG     := F.ReadString('ORACLE', 'TNSLOG', '');
  duser       := F.ReadString('ORACLE', 'User', '');
  dpass       := F.ReadString('ORACLE', 'Pass', '');
 // DUSERSIPM :=  F.ReadString('ORACLE', 'user_sipm', '');
 // DPASSSIPM :=  F.ReadString('ORACLE', 'pass_sipm', '');
  //DUSERLOG  :=  F.ReadString('ORACLE', 'user_log', '');
  //DPASSLOG  :=  F.ReadString('ORACLE', 'pass_log', '');
  vdb         := F.ReadString('ORACLE', 'vdb', '');

  // Rev adis
  MyEmailHostIp  := F.ReadString('EMAIL_SERVER', 'HOST', '');
  MyEmailPort    := strtoint(
                    F.ReadString('EMAIL_SERVER', 'PORT', ''));

  vheadertableline  := F.ReadString('HEADER_TABLE', 'HEADERTABLELINE', '');
  vheadertable      := F.ReadString('HEADER_TABLE', 'HEADERTABLE', '');
  vheadertabletotal := F.ReadString('HEADER_TABLE', 'HEADERTABLETOTAL', '');
  vheadertablespace1:= F.ReadString('HEADER_TABLE', 'HEADERTABLESPACE1', '');

  //ShowMessage(duser+'-'+dPASS);

  if vdb = '0' then begin
    USER      :=  F.ReadString('ORACLE', 'User', '');
    PASS      :=  F.ReadString('ORACLE', 'Pass', '');
    //USERSIPM :=  F.ReadString('ORACLE', 'user_sipm', '');
    //PASSSIPM :=  F.ReadString('ORACLE', 'pass_sipm', '');
    //USERLOG  :=  F.ReadString('ORACLE', 'user_log', '');
   // PASSLOG  :=  F.ReadString('ORACLE', 'pass_log', '');
    
    
    //Rev adis didtutup heula
    {F.WriteString('ORACLE', 'User', Denkrip(duser,'+'));
    F.WriteString('ORACLE', 'Pass', Denkrip(dpass,'+'));
    F.WriteString('ORACLE', 'vdb', '1');
    }
    //F.WriteString('ORACLE', 'user_sipm', Denkrip(DUSERSIPM,'+'));
   // F.WriteString('ORACLE', 'pass_sipm', Denkrip(DPASSSIPM,'+'));
   // F.WriteString('ORACLE', 'user_log',  Denkrip(DUSERLOG,'+'));
    //F.WriteString('ORACLE', 'pass_log',  Denkrip(DPASSLOG,'+'));

  end else begin
    USER := Denkrip(duser,'-');
    PASS := Denkrip(dpass,'-');
    USERSIPM := Denkrip(DUSERSIPM,'-');
    PASSSIPM := Denkrip(DPASSSIPM,'-');
    USERLOG := Denkrip(DUSERLOG,'-');
    PASSLOG := Denkrip(DPASSLOG,'-');
  end;

  //showmessage(USER+'---'+PASS);
 // FAppDir := ExtractFilePath(Application.ExeName);
  date_trans_awal.Date := now-1;
  date_trans_akhir.Date := now-1;
  date_trans_awal_dist.Date := now-1;
  date_trans_akhir_dist.Date := now-1;
  //TabSheet1.TabVisible :=false;

  jumlahsw       := F.ReadInteger('SWITCHER', 'JUMLAH', 0);
  for i:=0 to jumlahsw-1 do begin
    Rchannel.Items.Add(F.ReadString('SWITCHER',inttostr(i),''));
  end;
end;

procedure TFutama.BitBtn2Click(Sender: TObject);
var
ffile1,ffile2,trans_txt,jenis_trans,pdir,pathdir, pathfile: string ; tot_tran,tot_rptag,tot_rpindis,tot_rpppj,tot_rpbk,jml : integer ;
begin
    SVar_Final_report := TStringList.Create;

    ffile1 := FormatDateTime('yyyymmdd-hhnnss',now)+'.txt';
    pdir := Fappdir+'\Text\' ;
    copyFile(PansiChar(ffile2), Pansichar(pdir+ffile1),true) ;
        pathdir := Fappdir+'\Text\';
        pathfile := pathdir+ FormatDateTime('yyyymmdd-hhnnss',now)+'.txt' ;
        AssignFile(vfile,pathfile);
   Rewrite(vfile);
   writeln(vFile,'FLAG|DT|SWITCHERID|MERCHANT|REFNUM|SREFNUM|IDPEL|BL_TH|TRAN_AMOUNT|RP_TAG|RP_INSENTIF|VAT|RP_BK|BANKCODE') ;
   flush(vfile) ;
   CloseFile(vfile) ; 
end;

procedure TFutama.To_txtClick(Sender: TObject);
var
i : integer;
channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar,clembar,CRPbayar :string;
begin

     MemoFinal_report.Clear;
     MemoFinal_report.Lines.Add(padr('-',110,'-'));
     MemoFinal_report.Lines.Add(padr('Channel',10,' ')+padr('Jenis',10,' ')+padr('Kode_BANK',10,' ')+padr('Nama_BANK',20,' ')+padr('Tgl_Trans',15,' ') + padr('Suspect',9,' ')+padL('Lembar',12,' ')+padL('RPBayar',14,' ') );
     MemoFinal_report.Lines.Add(padr('-',110,'-'));

    while not dm.QFinal_Report.Eof do begin
        channel	  := PadR(dm.QFinal_Report.FieldByName('Channel').AsString,10,' ') ;
        jenis     := PadR(dm.QFinal_Report.FieldByName('jenis').AsString,10,' ') ;
        kode_bank	:= PadR(dm.QFinal_Report.FieldByName('kode_bank').AsString,10,' ') ;
        nama_bank	:= PadR(dm.QFinal_Report.FieldByName('nama_bank').AsString,20,' ') ;
        tgltrans	:= PadR(dm.QFinal_Report.FieldByName('tgltrans').AsString,15,' ') ;
        suspect 	:= PadR(dm.QFinal_Report.FieldByName('suspect').AsString,8,' ') ;
        lembar    := PadL(dm.QFinal_Report.FieldByName('lembar').AsString,12,' ') ;
        rpbayar	  := PadL(dm.QFinal_Report.FieldByName('rpbayar').AsString,15,' ');
        MemoFinal_report.Lines.Add( channel+jenis+kode_bank+nama_bank+tgltrans+suspect+lembar+rpbayar);
        Insert_Report_Post(channel,jenis,kode_bank,nama_bank,tgltrans,suspect,lembar,rpbayar);
        dm.QFinal_Report.Next;
    end;
    dm.QSum_R_post.Close;
    dm.QSum_R_post.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QSum_post.sql'));
    dm.QSum_R_post.Open;
    clembar :=  dm.QSum_R_post.fieldbyname('LEMBAR').AsString;
    Crpbayar := dm.QSum_R_post.fieldbyname('RPBAYAR').AsString;
    MemoFinal_report.Lines.Add(padr('-',110,'-'));
    MemoFinal_report.Lines.Add( Padr('Total',75,' ')+ padl(Clembar,10,' ')+padl(Crpbayar,15,' '));
    MemoFinal_report.Lines.Add(padr('-',110,'-'));

    dm.DBreport.StartTransaction;
    dm.Qinsert_post.Close;
    dm.Qinsert_post.SQL.Text := 'delete from rekon55.temp_log_report_post';
    dm.Qinsert_post.ExecSQL;
    DM.DBreport.Commit;

end;

procedure TFutama.B01Click(Sender: TObject);
var
i : integer;
Clembar,Crpbayar :double  ;
channel,jenis,kode_bank,nama_bank,nama_transaksi,tgltrans,suspect,lembar,rpbayar,kdpp,tgl_rekon,tglbayar :string;
tg1, tg2,header:string;
begin

    tg1 := formatdatetime('dd',date_trans_awal.Date);
    tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir.Date);

    if date_trans_awal.Date <> date_trans_akhir.Date then begin
      header := 'DATA SUDAH SETTLE dan kami kirimkan summary data PLN '+ Rproduk.Items[Rproduk.itemindex]+' '+'Terpusat tgl : ' +tg1 +' - '+tg2+' '+', sebagai berikut :';
    end else begin
      header := 'DATA SUDAH SETTLE dan kami kirimkan summary data PLN '+ Rproduk.Items[Rproduk.itemindex]+' '+'Terpusat tgl : ' +tg2+' '+', sebagai berikut :';
    end;

    Clembar  := 0;
    Crpbayar := 0;

  if (Rproduk.ItemIndex = -1)or(Rchannel.ItemIndex=-1)  then begin
    ShowMessage('Pilih Produk  / Channel');
  end else if Rproduk.ItemIndex = 0 then begin{postpaid}
       dm.Qkonfirmasi.Close;
       dm.Qkonfirmasi.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QKONFIRMASI_SW_POST.sql'));
       dm.Qkonfirmasi.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
       dm.Qkonfirmasi.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
       dm.Qkonfirmasi.ParamByName('channel').AsString := Rchannel.Text;
       dm.Qkonfirmasi.Open;

       MemoFinal_report.Clear;
       MemoFinal_report.Lines.Add('');
       MemoFinal_report.Lines.Add('Yth Bapak / Ibu,');
       MemoFinal_report.Lines.Add(header);
       MemoFinal_report.Lines.Add('');
       

       // Rev adis (header kolom table )
       MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
       MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
       MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );

       while not dm.Qkonfirmasi.Eof do begin
              channel	  := PadR(dm.Qkonfirmasi.FieldByName('PRODUK').AsString,20,' ') ;
              jenis     := PadR(dm.Qkonfirmasi.FieldByName('kode_bank').AsString,9,' ') ;
              kode_bank	:= PadR(dm.Qkonfirmasi.FieldByName('nama_bank').AsString,30,' ') ;
              nama_bank	:= PadR(dm.Qkonfirmasi.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
              tgltrans	:= PadR(dm.Qkonfirmasi.FieldByName('tgltrans').AsString,10,' ') ;
              suspect 	:= PadR(dm.Qkonfirmasi.FieldByName('suspect').AsString,11,' ') ;
              lembar    := dm.Qkonfirmasi.FieldByName('lembar').AsString;
              rpbayar   := dm.Qkonfirmasi.FieldByName('rpbayar').AsString;

              clembar   := clembar + StrToFloat(lembar);
              Crpbayar  := crpbayar+ StrToFloat(RPbayar);

              lembar    := PadL(FormatFloat('#,##0',dm.Qkonfirmasi.FieldByName('lembar').AsFloat),11,' ') ;
              rpbayar	  := PadL(FormatFloat('#,##0',dm.Qkonfirmasi.FieldByName('rpbayar').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              dm.Qkonfirmasi.Next;
        end;

        //Rev adis total
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
         MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
       
        {MemoFinal_report.Lines.Add(vheadertableline );
        MemoFinal_report.Lines.Add(padr(' ',2,' ')+ vheadertabletotal +
                                   padr(' ',strtoint(vheadertablespace1),' ')+
                                   padl(Formatfloat('#,##0',Clembar),11,' ')+
                                   padl(formatfloat('#,###0',Crpbayar),23,' '));
        MemoFinal_report.Lines.Add(vheadertableline );
        }
        MemoFinal_report.Lines.Add('');
        //MemoFinal_report.Lines.Add('Agar kiranya '+Rchannel.Text+' juga dapat mengirimkan rekap summary kepada kami untuk');
        //MemoFinal_report.Lines.Add('dapat kami komparasikan.');
        MemoFinal_report.Lines.Add('Atas perhatiannya kami menyampaikan terima kasih. ');
        MemoFinal_report.Lines.Add('');

        if date_trans_awal.Date <> date_trans_akhir.Date then begin
          ledSubject.Text := 'P2APST - POSTPAID TERPUSAT ' + CBdist.Text+#32+tg1 +' - '+tg2+' '+Rchannel.Text;
        end else begin
          ledSubject.Text := 'P2APST - POSTPAID TERPUSAT ' + tg2+#32+Rchannel.Text;
        end;

  end else if Rproduk.ItemIndex = 1 then begin   {prepaid}
         dm.Qkonfirmasi.Close;
         dm.Qkonfirmasi.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QKONFIRMASI_SW_PRE.sql'));
         dm.Qkonfirmasi.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
         dm.Qkonfirmasi.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
         dm.Qkonfirmasi.ParamByName('channel').AsString := Rchannel.Text;
         dm.Qkonfirmasi.Open;

         MemoFinal_report.Clear;
         MemoFinal_report.Lines.Add('');
         MemoFinal_report.Lines.Add('Yth Bapak / Ibu,');
         MemoFinal_report.Lines.Add(header);
         MemoFinal_report.Lines.Add('');

         {
         Rev adis
         MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('Channel',10,' ')+CHR(9)+padr('Jenis',15,' ')+CHR(9)+padr('KODE_BANK',10,' ')+CHR(9)+padr('Nama BANK',30,' ') +CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('  Lembar',10,' ')+CHR(9)+padL(' RPBayar',20,' ') );
         MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-') +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         }

         MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
         MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
         
         while not dm.Qkonfirmasi.Eof do begin
                  channel	  := PadR(dm.Qkonfirmasi.FieldByName('PRODUK').AsString,20,' ') ;
                  jenis     := PadR(dm.Qkonfirmasi.FieldByName('kode_bank').AsString,9,' ') ;
                  kode_bank	:= PadR(dm.Qkonfirmasi.FieldByName('nama_bank').AsString,30,' ') ;
                  nama_bank	:= PadR(dm.Qkonfirmasi.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
                  tglbayar	:= PadR(dm.Qkonfirmasi.FieldByName('tglbayar').AsString,12,' ') ;
                  //suspect 	:= PadR(dm.Qkonfirmasi.FieldByName('suspect').AsString,11,' ') ;
                  lembar    := dm.Qkonfirmasi.FieldByName('lembar').AsString;
                  rpbayar   := dm.Qkonfirmasi.FieldByName('rpbayar').AsString;

                  clembar   := clembar + StrToFloat(lembar);
                  Crpbayar  := crpbayar+ StrToFloat(RPbayar);

                  lembar    := PadL(Formatfloat('#,##0',dm.Qkonfirmasi.FieldByName('lembar').Asfloat),11,' ') ;
                  rpbayar	  := PadL(Formatfloat('#,##0',dm.Qkonfirmasi.FieldByName('rpbayar').AsFloat),20,' ');
                  MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tglbayar+CHR(9)+lembar+CHR(9)+rpbayar);
                  dm.Qkonfirmasi.Next;
         end;

        {
         MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-') +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add( Padr('Total :',10,' ')+CHR(9)+padr(' ',15,' ')+CHR(9)+padr(' ',10,' ')+CHR(9)+padr(' ',30,' ') +CHR(9)+padr(' ',10,' ')+chr(9)+padl(Formatfloat('#,##0',Clembar),10,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
         MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',10,'-')+CHR(9)+padr('-',30,'-') +CHR(9)+padr('-',10,'-') +CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',20,'-') );
         }
        //Rev adis total
        MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
        MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
        MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );

        MemoFinal_report.Lines.Add('');
         //MemoFinal_report.Lines.Add('Agar kiranya '+Rchannel.Text+' juga dapat mengirimkan rekap summary kepada kami untuk');
         //MemoFinal_report.Lines.Add('dapat kami komparasikan.');
         MemoFinal_report.Lines.Add('Atas perhatiannya kami menyampaikan terima kasih. ');
         MemoFinal_report.Lines.Add('');
         if date_trans_awal.Date <> date_trans_akhir.Date then begin
           ledSubject.Text := 'P2APST - PREPAID TERPUSAT ' + CBdist.Text+#32+tg1 +' - '+tg2+' '+Rchannel.Text;
         end else begin
           ledSubject.Text := 'P2APST - PREPAID TERPUSAT ' + tg2+#32+Rchannel.Text;
         end;

  end else begin     {nontaglis}
         dm.Qkonfirmasi.Close;
         dm.Qkonfirmasi.SQL.LoadFromFile(ExpandFileName(Fappdir+'/sql_report/QKONFIRMASI_SW_NTLS.sql'));
         dm.Qkonfirmasi.parambyname('tg1').AsString := FormatDateTime('yyyymmdd', date_trans_awal.Date);
         dm.Qkonfirmasi.parambyname('tg2').AsString := FormatDateTime('yyyymmdd', date_trans_akhir.Date);
         dm.Qkonfirmasi.ParamByName('channel').AsString := Rchannel.Text;
         dm.Qkonfirmasi.Open;

         MemoFinal_report.Clear;
         MemoFinal_report.Lines.Add('');
         MemoFinal_report.Lines.Add('Yth Bapak / Ibu,');
         MemoFinal_report.Lines.Add(header);
         MemoFinal_report.Lines.Add('');
         {
         Rev adis
         MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',35,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr('CHANNEL',10,' ')+CHR(9)+padr('KDPP',15,' ')+CHR(9)+padr('NAMA_TRANSAKSI',35,' ')+CHR(9)+padr('NAMA_BANK',30,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
         MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',35,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
         }
         MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
         MemoFinal_report.Lines.Add(padr(' ',3,' ')+padr('PRODUK',17,' ')+CHR(9)+padr('KODE_BANK',15,' ')+CHR(9)+padr('NAMA_BANK',25,' ')+CHR(9)+padr('KODE_GATEWAY',12,' ')+CHR(9)+padr('TGLBAYAR',10,' ')+CHR(9)+padL('LEMBAR',11,' ')+CHR(9)+padL('RPBAYAR',20,' ') );
         MemoFinal_report.Lines.Add(                padr('-',20,'-')     +CHR(9)+padr('-',9,'-')         +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')     +CHR(9)+padL('-',20,'-') );
         
          while not dm.Qkonfirmasi.Eof do begin
              channel	  := PadR(dm.Qkonfirmasi.FieldByName('PRODUK').AsString,20,' ') ;
              jenis     := PadR(dm.Qkonfirmasi.FieldByName('kode_bank').AsString,9,' ') ;
              kode_bank	:= PadR(dm.Qkonfirmasi.FieldByName('nama_bank').AsString,30,' ') ;
              nama_bank	:= PadR(dm.Qkonfirmasi.FieldByName('KODE_GATEWAY').AsString,12,' ') ;
              tgltrans	:= PadR(dm.Qkonfirmasi.FieldByName('tgltrans').AsString,10,' ') ;
              suspect 	:= PadR(dm.Qkonfirmasi.FieldByName('suspect').AsString,11,' ') ;
              lembar    := dm.Qkonfirmasi.FieldByName('lembar').AsString;
              rpbayar   := dm.Qkonfirmasi.FieldByName('rpbayar').AsString;


              clembar         := clembar + StrToFloat(lembar);
              Crpbayar        := crpbayar+ StrToFloat(RPbayar);

              lembar          := PadL(FormatFloat('#,##0',dm.Qkonfirmasi.FieldByName('LEMBAR').AsFloat),11,' ') ;
              rpbayar	        := PadL(FormatFloat('#,##0',dm.Qkonfirmasi.FieldByName('RPBAYAR').AsFloat),20,' ');
              MemoFinal_report.Lines.Add( channel+CHR(9)+jenis+CHR(9)+kode_bank+CHR(9)+nama_bank+CHR(9)+tgltrans+CHR(9)+lembar+ CHR(9)+rpbayar);
              dm.Qkonfirmasi.Next;
          end;

          {
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',35,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add( padr('TOTAL :',10,' ')+CHR(9)+padr(' ',15,' ')+CHR(9)+padr(' ',35,' ')+CHR(9)+padr(' ',30,' ')+CHR(9)+padr(' ',10,' ')+ CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')+CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
          MemoFinal_report.Lines.Add(padr('-',10,'-')+CHR(9)+padr('-',15,'-')+CHR(9)+padr('-',35,'-')+CHR(9)+padr('-',30,'-')+CHR(9)+padL('-',10,'-')+CHR(9)+padL('-',11,'-')+CHR(9)+padL('-',20,'-') );
          }
          //Rev adis total
          MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );
          MemoFinal_report.Lines.Add(padr('Total :',20,' ') +CHR(9)+padr(' ',9,' ')        +CHR(9)+padr(' ',30,' ')        +CHR(9)+padr(' ',12,' ')           +CHR(9)+padr(' ',10,' ')       +CHR(9)+padl(Formatfloat('#,##0',Clembar),11,' ')     +CHR(9)+padl(formatfloat('#,###0',Crpbayar),20,' '));
          MemoFinal_report.Lines.Add(padr('-',20,'-')       +CHR(9)+padr('-',9,'-')        +CHR(9)+padr('-',30,'-')        +CHR(9)+padr('-',12,'-')           +CHR(9)+padr('-',10,'-')       +CHR(9)+padL('-',11,'-')                              +CHR(9)+padL('-',20,'-') );


          MemoFinal_report.Lines.Add('');
         // MemoFinal_report.Lines.Add('Agar kiranya '+Rchannel.Text+' juga dapat mengirimkan rekap summary kepada kami untuk dapat kami komparasikan.');
          MemoFinal_report.Lines.Add('Atas perhatiannya kami menyampaikan terima kasih. ');
          MemoFinal_report.Lines.Add('');
          if date_trans_awal.Date <> date_trans_akhir.Date then begin
            ledSubject.Text := 'P2APST - NONTAGLIS TERPUSAT ' +tg1 +' - '+tg2+' '+Rchannel.Text;
          end else begin
            ledSubject.Text := 'P2APST - NONTAGLIS TERPUSAT ' + Uppercase(tg2)+' '+Rchannel.Text;
          end;
  end;
end;


procedure TFutama.BfilterClick(Sender: TObject);
begin
dm.Qkonfirmasi.Filter :='channel='+ quotedstr(rchannel.Text);
dm.Qkonfirmasi.Filtered:=true;
end;

procedure TFutama.btnSendMailClick(Sender: TObject);
var
user,date : string;
count : Integer;
begin

//if ledFrom.Text =
{
  date := FormatDateTime('yyyymmdd',now);
  dm.qrekap_rekon.SQL.Text := 'select * from rekon.rekap_rekon '+
                              'where tglrekon=:tgl';
  dm.qrekap_rekon.ParamByName('tgl').AsString := date;
  dm.qrekap_rekon.Open;
  count := dm.qrekap_rekon.RecordCount;
}
  //if count = 0 then begin
    //ShowMessage('Untuk Mengerjakan Final Report'+#13+'Rekapitulasi Rekon Harus Di Aprrove Oleh Atasan !!');
  //end else begin

      //Revisi adis
      //user := copy(ledfrom.Items[ledfrom.itemindex],1,length(ledFrom.Items[ledfrom.itemindex])-10);
      user := copy(ledfrom.Items[ledfrom.itemindex],1,Pos('@',ledFrom.Items[ledfrom.itemindex])-1);

      StatusMemo.Clear;
      //setup SMTP
      //SMTP.Host := ledHost.Text;
      //SMTP.Port := 25;

      //setup mail message
      MailMessage.From.Address := ledFrom.Text  ;
      MailMessage.Recipients.EMailAddresses := ledTo.Text + ',' + ledCC.Text +','+ ledFrom.Text;

      MailMessage.Subject := ledSubject.Text;
      MailMessage.Body.Text := MemoFinal_report.Text;

      if FileExists(ledAttachment.Text) then
        TIdAttachment.Create(MailMessage.MessageParts, ledAttachment.Text);

      //send mail
      try
        try
          SMTP.Disconnect;
          {SMTP.AuthenticationType := atLogin;
          SMTP.Username := user;
          SMTP.Password := epass.Text;
          }
          //showmessage('Chek 1 :'+user+' -- '+epass.Text );
          //Rev adis
          SMTP.AuthenticationType := atLogin;
          SMTP.Host     := MyEmailHostIp;
          SMTP.Username := MyEmailUser;
          SMTP.Password := MyEmailPassword;
          if MyEmailPort <> 0 Then Begin SMTP.Port     := MyEmailPort; end;
          SMTP.Connect(1000);
          SMTP.Send(MailMessage);
          ShowMessage('Proses Email Telah Berhasil');
        except on E:Exception do
          StatusMemo.Lines.Insert(0, 'ERROR: ' + E.Message);
        end;
      finally
        if SMTP.Connected then SMTP.Disconnect;
      end;
  //end;

end;

procedure TFutama.SMTPStatus(ASender: TObject; const AStatus: TIdStatus;
  const AStatusText: String);
begin
  StatusMemo.Lines.Insert(0,'Status: ' + AStatusText);
end;

procedure TFutama.BitBtn1Click(Sender: TObject);
var
ttd,kantor,alamat : string;
F :Tinifile;
begin
  with dm.DBreport  do begin
    Connected := false;
    try
      Params.Values['SERVER NAME'] := TNS;
      Params.Values['USER NAME'] := USER;
      Params.Values['PASSWORD'] := PASS;
      Connected := true;
    except
      ShowMessage('DataBase Tidak Konek');
    end;
  end;

  FAppDir := ExtractFilePath(Application.ExeName);
  FConfigFile := ExpandFileName(FAppDir + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
  vheadertable:= F.ReadString('HEADER_TABLE', 'HEADERTABLE', '');

kantor :='P2APST - PT. PLN (Persero) PUSAT | JL. TRUNOJOYO BLOK M I-135 JAKARTA 12160';
alamat :='';
  if RTindakan.ItemIndex = -1 then begin
    ShowMessage('Pilih Salah Satu ( LAPORAN INTERN / KONFIRMASI SWITCHING )')
  end else begin
    if RTindakan.ItemIndex = 0 then begin
      B1Click(sender)
    end else if RTindakan.ItemIndex = 1 then begin
      //revadis
      //anakusaha;
      anakusaha_h2h;
    end else begin
      B01Click(sender);
    end ;
{
    if ledFrom.ItemIndex = 0 then begin
      ttd := 'Peri Permana';
    end else if ledFrom.ItemIndex = 1 then begin
      ttd := '/ S / L / A / M / E / T /  / I / S / M / A / N / T / O /' ;
      kantor :='P2APST - PT. PLN (Persero) PUSAT | JL. TRUNOJOYO BLOK M I-135 JAKARTA 12160' ;
    end else if ledFrom.ItemIndex = 2 then begin
      ttd := 'Dewi Sintawati';
      kantor :='P2APST - PT. PLN (Persero) PUSAT | JL. TRUNOJOYO BLOK M I-135 JAKARTA 12160' ;
    end else if ledFrom.ItemIndex = 3 then begin
      ttd := '*_-' ;
    end;
}
    if ledFrom.ItemIndex = 0 then begin
      ttd := 'Tim Rekonsiliasi';
    end;


      if (RTindakan.ItemIndex = 0) and(count_rekap=0) then begin

      end else begin
        btnSendMail.Enabled := true;
        kantor :='P2APST - PT. PLN (Persero) PUSAT | JL. TRUNOJOYO BLOK M I-135 JAKARTA 12160' ;

        MemoFinal_report.Lines.Add('');
        MemoFinal_report.Lines.Add('Salam,');
        MemoFinal_report.Lines.Add(ttd);
        MemoFinal_report.Lines.Add(kantor);
        MemoFinal_report.Lines.Add(Alamat);

        MemoFinal_report.Lines.Add('');
        MemoFinal_report.Lines.Add('Perhatian :');
        MemoFinal_report.Lines.Add('E-mail ini dan lampirannya ( bila ada) hanya ditujukan kepada penerima yang tercantum di atas. Jika Anda bukan yang dituju,mohon ') ;
        MemoFinal_report.Lines.Add('segera memberitahukan kami di alamat email yang tercantum di atas dan segera menghapus e-mail ini  beserta lampirannya. Anda ') ;
        MemoFinal_report.Lines.Add('tidak  diperkenankan untuk memanfaatkan, menyebarkan, mendistribusikan, atau menggandakannya. Semua pendapat dalam e-mail ini ') ;
        MemoFinal_report.Lines.Add('merupakan pendapat pribadi pengirim yang bersangkutan, kecuali telah terdapat kesepakatan  bahwa e-mail ini termasuk salah satu bentuk ') ;
        MemoFinal_report.Lines.Add('komunikasi kedinasan yang dapat diterima oleh kedua pihak. ') ;
    end;
  end;

end;

procedure TFutama.RchannelChange(Sender: TObject);
  var
  F: TIniFile;
  cc :string;
begin

  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
  CC :=   F.ReadString('CC', 'PUSAT',  '');
{
  if rchannel.ItemIndex = 0 then begin
      ledTo.text := 'adhitya.wiraguna@artajasa.co.id; erikson.donald@artajasa.co.id;evand@artajasa.co.id';
  end else if rchannel.ItemIndex = 1 then begin
      ledTo.text := 'ppobjatel@gmail.com;dani_sunandar@ymail.com';
  end else if rchannel.ItemIndex = 2 then begin
      ledTo.text := 'customercare@optima-exchange.com;teguh_4li@yahoo.com;fitriany.dachlan@bni.co.id;budi.santoso@bni.co.id;sony.ekos@bni.co.id;simon.marthanu@gmail.com;catur@jatelindo.com;helpdesk@jatelindo.com;helpdesk@optima-exchange.info' ;
  end else if rchannel.ItemIndex = 3 then begin
      ledTo.text := 'nina@flashmobile.co.id;gesya@flashmobile.co.id;dedy.a@flashmobile.co.id;edwin@flashmobile.co.id;dyar@flashmobile.co.id';
  end else if rchannel.ItemIndex = 4 then begin
      ledTo.text := 'reconcile@saranaonline.com; operator@saranaonline.com; igede_aiimbawa@saranaonline.com; igede_arimbawa@saranaonline.com; mlpoteambdg@saranaonline.com;agus_purwanto@saranaonline.com' ;
  end else if rchannel.ItemIndex = 5 then begin
      ledTo.text := 'lahta@gsp.co.id;baqir@gsp.co.id;hernowo@gsp.co.id;slametps@gsp.co.id';
  end else if rchannel.ItemIndex = 6 then begin
      ledTo.text := 'selvi@vsi.co.id; yusi@vsi.co.id;baqir@onpays.com;hendri@vsi.co.id;baqir@vsi.co.id;lahta@vsi.co.id;maulia@vsi.co.id';
  end else if rchannel.ItemIndex = 7 then begin
      ledTo.text := 'suwito@nurama.com;bembig@nurama.com';
  end else if rchannel.ItemIndex = 8 then begin
      ledTo.text := 'erick@starlink-solusi.nets;ilman@starlink-solusi.nets;nandanp@starlink-solusi.nets;ilman@starlink-solusi.net;nandanp@starlink-solusi.net';
  end else if rchannel.ItemIndex  = 9 then begin
      Ledto.text := 'ganda.hendranata@magnakarsa.co.id;jakobus@magnakarsa.co.id;krishna@magnakarsa.co.id;helpdesk@magnakarsa.co.id';
  end;
}
      ///ledCC.text := 'peri.permana@pln.co.id; muslim69@pln.co.id;s.ismanto@pln.co.id;dewi.sintawati@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;Tyastuti@pln.co.id;ratna.srimulyanti@pln.co.id;';
      //ledCC.Text :=ledCC.Text + 'nindita.sri@pln.co.id;fakhrul.raji@pln.co.id;arih.h.anwari@pln.co.id';

  //loadalamat(Rchannel,ledto);
  //loadalamat(Rchannel.Text,ledto);
  loadalamat(Rchannel.Text);
  ledCC.Text := cc;

end;

procedure TFutama.btnAttachmentClick(Sender: TObject);
begin
  if AttachmentDialog.Execute then
    ledAttachment.Text := AttachmentDialog.FileName;
end;

procedure TFutama.BpassClick(Sender: TObject);
var
user,s : string;
begin

 MailMessage.From.Address := ledFrom.Text  ;
 MailMessage.Recipients.EMailAddresses := 'dicky.wibisana@pln.co.id';
 MailMessage.Subject := 'Login';

  s := ledfrom.Items[ledfrom.itemindex];
  user := copy(s,1,Pos('@',s)-1);

    try
      SMTP.Disconnect;
      smtp.Host := ledHost.Text;
      SMTP.AuthenticationType := atLogin;
      SMTP.Username :=  user;
      SMTP.Password :=  epass.Text;
      SMTP.Connect(1000);
      //MemoFinal_report.Lines.Assign(smtp.AuthSchemesSupported);

      SMTP.Send(MailMessage);

      PGutama.Visible := true ;
      //PGutama.Enabled := true ;
      ledFrom.Visible := false;
      epass.Visible := false;
      //rev adi
      Blog.Visible := false;
      LJuser.Visible := false;
      ljpass.Visible := false;
      loadparam;
      //Shape1.Visible :=false;
      Panel18.Visible :=false;
      WindowState := wsMaximized;
    Except
      on e : Exception do begin
          MessageDlg('Periksa Kembali password atau username.'+#13#10#13#10+e.Message,mtWarning,[mbok],0);
          PGutama.Visible := false ;
          ledFrom.Visible := true;
          epass.Visible := true;
          //rev adi
          Blog.Visible := true;
          LJuser.Visible := True;
          ljpass.Visible := true;
      end;
    end;
    PGutama.Pages[2].TabVisible := false;

end;

procedure TFutama.BTNlihat_DISTClick(Sender: TObject);
var
tg1,tg2, ttd, kantor, alamat : string;
begin

kantor := 'PT PLN (PERSERO) - SISTEM P2APST';
Alamat := 'JL. CIKAPUNDUNG TIMUR NO. 3  BANDUNG 40111 || TELP. 022-4230747 ext. 1352';

tg1 := formatdatetime('dd',date_trans_awal_dist.Date);
tg2 := formatdatetime('dd mmm yyyy',date_trans_akhir_dist.Date);

  if (RTindakan_DIST.ItemIndex = -1) or (CBdist.ItemIndex = -1 ) then begin
    ShowMessage('Pilih Distribusi / Pilih Salah Satu ( LAPORAN INTERN / KONFIRMASI SWITCHING )')
  end else begin
    if RTindakan_DIST.ItemIndex = 0 then begin
      Final_DISTRIBUSI;
      if date_trans_awal_dist.Date <> date_trans_akhir_dist.Date then begin
        Led_subjek_dist.Text := 'REPORT TRANSAKSI PREPAID ' + CBdist.Text+' '+tg1 +' - '+uppercase(tg2);
      end else begin
        Led_subjek_dist.Text := 'REPORT TRANSAKSI PREPAID ' + CBdist.Text+' '+uppercase(tg2);
        Led_cc_dist.Text := '';
      end;
    end else begin
      konfirmasi_distribusi;
      if date_trans_awal_dist.Date <> date_trans_akhir_dist.Date then begin
        Led_subjek_dist.Text := 'PREPAID ' + CBdist.Text+' '+tg1 +' - '+uppercase(tg2)+' '+CBChannel_DIST.Text;
      end else begin
        Led_subjek_dist.Text := 'PREPAID ' +CBdist.Text+' '+uppercase(tg2)+' '+ CBChannel_DIST.Text;
      end;
    end;
        Led_cc_dist.text := 'muslim69@pln.co.id;s.ismanto@pln.co.id;dewi.sintawati@pln.co.id;';

    if ledFrom.ItemIndex = 0 then begin
      ttd := 'Peri A. Permana';
    end else if ledFrom.ItemIndex = 1 then begin
      ttd := '/ S / L / A / M / E / T /  / I / S / M / A / N / T / O /' ;
    end else if ledFrom.ItemIndex = 2 then begin
      ttd := 'Dewi Sintawati';
    end else if ledFrom.ItemIndex = 3 then begin
      ttd := '-dicky-' ;
    end;
    Memo_FN_DIST.Lines.Add('');
    Memo_FN_DIST.Lines.Add('Salam,');
    Memo_FN_DIST.Lines.Add(ttd);
    Memo_FN_DIST.Lines.Add(kantor);
    Memo_FN_DIST.Lines.Add(Alamat);
    Memo_FN_DIST.Lines.Add('');
    Memo_FN_DIST.Lines.Add('Perhatian :');
    Memo_FN_DIST.Lines.Add('E-mail ini dan lampirannya ( bila ada) hanya ditujukan kepada penerima yang tercantum di atas. Jika Anda bukan yang dituju,mohon ') ;
    Memo_FN_DIST.Lines.Add('segera memberitahukan kami di alamat email yang tercantum di atas dan segera menghapus e-mail ini  beserta lampirannya. Anda ') ;
    Memo_FN_DIST.Lines.Add('tidak  diperkenankan untuk memanfaatkan, menyebarkan, mendistribusikan, atau menggandakannya. Semua pendapat dalam e-mail ini ') ;
    Memo_FN_DIST.Lines.Add('merupakan pendapat pribadi pengirim yang bersangkutan, kecuali telah terdapat kesepakatan  bahwa e-mail ini termasuk salah satu bentuk ') ;
    Memo_FN_DIST.Lines.Add('komunikasi kedinasan yang dapat diterima oleh kedua pihak. ') ;
  end;



end;

procedure TFutama.CBChannel_DISTChange(Sender: TObject);
  var
  F: TIniFile;
  cc :string;
begin

  FConfigFile := ExpandFileName(FAPPDIR + '\email_report.ini');
  F := TIniFile.Create(FConfigFile);
  CC :=   F.ReadString('CC', 'DIST', '');
{
  if CBChannel_DIST.ItemIndex = 0 then begin
      Led_to_dist.text := 'adhitya.wiraguna@artajasa.co.id; erikson.donald@artajasa.co.id;evand@artajasa.co.id';
  end else if CBChannel_DIST.ItemIndex = 1 then begin
      Led_to_dist.text := 'ppobjatel@gmail.com;dani_sunandar@ymail.com';
  end else if CBChannel_DIST.ItemIndex = 2 then begin
      Led_to_dist.text := 'customercare@optima-exchange.com;teguh_4li@yahoo.com;fitriany.dachlan@bni.co.id;budi.santoso@bni.co.id;sony.ekos@bni.co.id;simon.marthanu@gmail.com;catur@jatelindo.com;helpdesk@jatelindo.com;helpdesk@optima-exchange.info' ;
  end else if CBChannel_DIST.ItemIndex = 3 then begin
      Led_to_dist.text := 'nina@flashmobile.co.id; 400sopp@posindonesia.co.id; arvi@flashmobile.co.id;gesya@flashmobile.co.id;dedy.a@flashmobile.co.id;dkg@flashmobile.co.id;edwin@flashmobile.co.id;sutanto@flashmobile.co.id';
  end else if CBChannel_DIST.ItemIndex = 4 then begin
      Led_to_dist.text := 'reconcile@saranaonline.com; operator@saranaonline.com; igede_aiimbawa@saranaonline.com; igede_arimbawa@saranaonline.com; mlpoteambdg@saranaonline.com;agus_purwanto@saranaonline.com' ;
  end else if CBChannel_DIST.ItemIndex = 5 then begin
      Led_to_dist.text := 'lahta@gsp.co.id;baqir@gsp.co.id;hernowo@gsp.co.id;slametps@gsp.co.id';
  end else if CBChannel_DIST.ItemIndex = 6 then begin
      Led_to_dist.text := 'selvi@vsi.co.id; yusi@vsi.co.id;baqir@onpays.com;hendri@vsi.co.id;baqir@vsi.co.id;lahta@vsi.co.id;maulia@vsi.co.id';
  end else if CBChannel_DIST.ItemIndex = 7 then begin
      Led_to_dist.text := 'ganda.hendranata@magnakarsa.co.id;jakobus@magnakarsa.co.id;krishna@magnakarsa.co.id;helpdesk@magnakarsa.co.id';
  end;
  //Led_cc_dist.text := 'peri.permana@pln.co.id; muslim69@pln.co.id;s.ismanto@pln.co.id;dewi.sintawati@pln.co.id;refa.purwati@pln.co.id;densuper@pln.co.id;iskandar.kl100@pln.co.id;Tyastuti@pln.co.id';
}
  loadalamat(CBChannel_DIST.Text);
  Led_cc_dist.text := cc;
end;

procedure TFutama.BTNsend_DISTClick(Sender: TObject);
var
user,s : string;
begin

//if ledFrom.Text =

//user := copy(ledfrom.Items[ledfrom.itemindex],1,length(ledFrom.Items[ledfrom.itemindex])-10);
s := ledfrom.Items[ledfrom.itemindex];
user := copy(s,1,Pos('@',s)-1);
  StatusMemo.Clear;
  //setup SMTP
  SMTP.Host := ledHost.Text;
  SMTP.Port := 25;

  //setup mail message
  MailMessage.From.Address := ledFrom.Text  ;
  MailMessage.Recipients.EMailAddresses := Led_to_dist.Text + ',' + Led_cc_dist.Text +','+ ledFrom.Text;

  MailMessage.Subject := Led_subjek_dist.Text;
  MailMessage.Body.Text := Memo_FN_DIST.Text;

  if FileExists(ledAttachment.Text) then
    TIdAttachment.Create(MailMessage.MessageParts, ledAttachment.Text);

  //send mail
  try
    try
      SMTP.Disconnect;
      SMTP.AuthenticationType := atLogin;
      SMTP.Username := user;
      SMTP.Password := epass.Text;
      SMTP.Connect(1000);
      SMTP.Send(MailMessage);
      ShowMessage('Proses Email Telah Berhasil');
    except on E:Exception do
      StatusMemo.Lines.Insert(0, 'ERROR: ' + E.Message);
    end;
  finally
    if SMTP.Connected then SMTP.Disconnect;
  end;

end;

procedure TFutama.Button1Click(Sender: TObject);
begin
    CurrText.Style := CurrText.Style + [fsBold];
end;

procedure TFutama.Button2Click(Sender: TObject);
begin
    CurrText.Style := CurrText.Style - [fsBold];
end;

procedure TFutama.SpeedButton1Click(Sender: TObject);
var
  F: TIniFile;
  email :string;
begin

if MessageDlg('apakah anda akan menambah alamat email ke switching ' + RPchannel.Text + ' ? ',mtConfirmation,[mbyes,mbno],0)=mryes then begin
      F := TIniFile.Create(FConfigFile);
      email := F.ReadString('ALAMAT',RPchannel.Text,'');
    try
      F.WriteString('ALAMAT',RPchannel.Text, email+';'+Edit_email.Text);
      ShowMessage('Alamat ' + '"'+Edit_email.Text +'"'+' Berhasil Disimpan..!');
    except
      ShowMessage('Gagal Insert.');
    end;
end;

end;

procedure TFutama.RTindakanClick(Sender: TObject);
begin
    if RTindakan.ItemIndex = 0 then begin
      CBANAK.Visible := false;
    end else if RTindakan.ItemIndex = 1 then begin
      CBANAK.Visible := true;
    end else begin
      CBANAK.Visible := false;
    end ;
end;

{procedure TFutama.BloginClick(Sender: TObject);
var
user,s : string;
begin

 MailMessage.From.Address := ledFrom.Text  ;
 MailMessage.Recipients.EMailAddresses := 'dicky.wibisana@pln.co.id';
 MailMessage.Subject := 'Login';

  s := ledfrom.Items[ledfrom.itemindex];
  user := copy(s,1,Pos('@',s)-1);

    try
      SMTP.Disconnect;
      smtp.Host := ledHost.Text;
      SMTP.AuthenticationType := atLogin;
      SMTP.Username :=  user;
      SMTP.Password :=  epass.Text;
      SMTP.Connect(1000);
      //MemoFinal_report.Lines.Assign(smtp.AuthSchemesSupported);

      SMTP.Send(MailMessage);

      PGutama.Visible := true ;
      //PGutama.Enabled := true ;
      ledFrom.Visible := false;
      epass.Visible := false;
      //rev adi Blog.Visible := false;
      LJuser.Visible := false;
      ljpass.Visible := false;
      loadparam;
      //Shape1.Visible :=false;
      Panel18.Visible :=false;
      WindowState := wsMaximized;
    Except
      on e : Exception do begin
          MessageDlg('Periksa Kembali password atau username.'+#13#10#13#10+e.Message,mtWarning,[mbok],0);
          PGutama.Visible := false ;
          ledFrom.Visible := true;
          epass.Visible := true;
          //rev adi Blog.Visible := true;
          LJuser.Visible := True;
          ljpass.Visible := true;
      end;
    end;
    PGutama.Pages[2].TabVisible := false;

end;
}

procedure TFutama.BlogClick(Sender: TObject);
var
user,s : string;
begin

 MailMessage.From.Address := ledFrom.Text  ;
 MailMessage.Recipients.EMailAddresses := 'dicky.wibisana@pln.co.id';
 MailMessage.Subject := 'Login';

  s := ledfrom.Items[ledfrom.itemindex];
  user := copy(s,1,Pos('@',s)-1);

    try
      {SMTP.Disconnect;
      smtp.Host := ledHost.Text;
      SMTP.AuthenticationType := atLogin;
      SMTP.Username :=  user;
      SMTP.Password :=  epass.Text;
      SMTP.Connect(1000);
      //MemoFinal_report.Lines.Assign(smtp.AuthSchemesSupported);

      SMTP.Send(MailMessage);
       }
      PGutama.Visible := true ;
      //PGutama.Enabled := true ;
      ledFrom.Visible := false;
      epass.Visible := false;
      //rev adi
      Blog.Visible := false;
      LJuser.Visible := false;
      ljpass.Visible := false;
      loadparam;
      //Shape1.Visible :=false;
      Panel18.Visible :=false;
      WindowState := wsMaximized;
    Except
      on e : Exception do begin
          MessageDlg('Periksa Kembali password atau username.'+#13#10#13#10+e.Message,mtWarning,[mbok],0);
          PGutama.Visible := false ;
          ledFrom.Visible := true;
          epass.Visible := true;
          //rev adi
          Blog.Visible := true;
          LJuser.Visible := True;
          ljpass.Visible := true;
      end;
    end;
    PGutama.Pages[2].TabVisible := false;


end;

{procedure TFutama.BitBtn4Click(Sender: TObject);
begin
  //Rev adis email mstp ga jalan manuver langsung
  {if (ledFrom.Text = '') or (Epass.Text = '' ) Then begin
      showmessage('User atau Passsword Salah/Kosong.');
      ledFrom.SetFocus;
      exit;
  End;

  login_me;
  

  // Rev adis jalan pintas
      PGutama.Visible := true ;
      //PGutama.Enabled := true ;
      ledFrom.Visible := false;
      epass.Visible := false;
      //rev adi Blog.Visible := false;
      LJuser.Visible := false;
      ljpass.Visible := false;
      loadparam;
      //Shape1.Visible :=false;
      Panel18.Visible :=false;
      WindowState := wsMaximized;
      PGutama.Pages[2].TabVisible := false;
end;
 }
end.
