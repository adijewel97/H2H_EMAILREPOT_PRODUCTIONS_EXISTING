unit UnitLibrary;

interface

uses
  Windows, Forms, Classes, ComCtrls, Menus, Dialogs, UnitMyDialogs, dbTables;

function GetMonth(AMonth: string): integer;
function MyGetLocalFileSize(AFile: string): Longint;
function FtpConcatDir(ADir1, ADir2: string): string;
function FtpConcatDirFile(ADir, AFile: string): string;
procedure ParseTipeDanNamaFile(const AFileName: string; var ft, fn: string);
function Encrypt(s: string): string;
function Decrypt(s: string): string;
function SubstParamBlnThn(v, sBln, sThn: string): string;
function SubstParamKodeUPP(const v, sKodeUPP: string): string;
procedure OwnerTableOnly(List: TStrings);
function LastDay(y, m: word): word;
function LastDate(y, m: word): TDateTime;
function CommaString(s: string; p: integer): string;
procedure ShowForm(sFormName: string; iTag: integer);
procedure CreateMenu(Menu: TMenuItem; Node: TTreeNode; ptrProcedure: TNotifyEvent; AOwner: TComponent);
function GetKodeByTarifDaya(sTarif: string; fDaya: real): string; overload ;
function GetKodeByTarifDaya(sTarif: string; fDaya: real; sFlag: string): string;overload;
function GetKodeByTarifDaya(sTarif: string): string;overload;
function BooleanToStr(APar: boolean): string;
function GetMenuKode(Node: TTreeNode): string;
function GetUserPass(AUserID: string): string;
procedure SaveMenuTo(const AUserID, AFName: string; var AQuery: TQuery);
function ChangeUserPass(AUserID, ANewPass: string): boolean;
function IsUserDBA(AUserID: string): boolean;
function IsFirstTime: boolean;
function GenerateNamaFile(ATipe1, ATipe2: integer; ADir, AAPJ, AUPJ: string; ATgl1, ATgl2: TDateTime; AInc: boolean): string;
function CreateSubDir(AFile, ASubDir: string): string;
function AddFileName(AName, AAdd: string): string;
function RenameFileExt(AName, ANewExt: string): string;
function ForceFileName(const AFName: string): boolean;
function GetTrueFileName(const AFName: string): string;
function TableToListIDPEL_BLTH(Table1, Table2: TTable): string;
procedure ListToTableIDPEL_BLTH(AList: string; Table1, Table2: TTable);
function ParseIDPEL_BLTH(var AList: string; var AIdpel, ABlth: TStrings): boolean;
function HariTglJam(ADateTime: TDateTime): string;
function HariTgl(ADateTime: TDateTime): string;
function GetDateMingguan(ANamaHari: string): TDateTime;
function GetDateBulanan(ADate: TDateTime; ATgl: string): TDateTime;
function GetIndexHariOfMinggu(ANamaHari: string): integer;
function GetIndexHariOfBulan(ATgl: string): integer;
function GetNearestSunday(ADate: TDateTime): TDateTime;
function DaftarToListIn(ADaftar: string): string;
function MyEmptyTable(ATable: TTable): boolean;
function DayOfMonth(ADate: TDateTime): integer;
function IsEqualDayOfMonth(ADate1, ADate2: TDateTime): boolean;
function IsLastDate(ADate: TDateTime): boolean;
function DayToDate(ADay: integer; ADate: TDateTime): TDateTime;
function DateOnly(ADate: TDateTime): TDateTime;
function ExtractFTPFileName(AFileName: string): string;
function ExtractFTPFilePath(AFileName: string): string;
function MyMoveFile(ASrc, ADes: string): boolean;

// Message Dialog
function MyMessageDlg(const Msg: string; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons; HelpCtx: Longint): Integer;
function MyInfo(AMsg: string): integer;
function MyWarning(AMsg: string): integer;
function MyError(AMsg: string): integer;
function MyConfirm(AMsg: string; Buttons: TMsgDlgButtons): integer;

implementation

uses
  SysUtils, Controls, IniFiles, FileCtrl, UnitGlobal,
  UnitMyStrings;

function MyMessageDlg(const Msg: string; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons; HelpCtx: Longint): Integer;
begin
  Result := agMessageDlgPosHelp(Msg, DlgType, Buttons, HelpCtx, -1, -1, '');
end;

function Encrypt(s: string): string;
var
  i, m: integer;
  r, c: string;
begin
  if s='' then begin
    result := '';
  end else begin
    r := '';
    for i:=1 to 30 do begin
      c := Copy(s, i, 1);
      if c <> '' then begin
        m := Ord(c[1]);
        r := r + Chr( m + i );
      end else begin
        r := r + Chr( 2 );
      end;
    end;
    result := r;
  end;
end;

function Decrypt(s: string): string;
var
  i, m: integer;
  r, c: string;
begin
  r := '';
  for i:=1 to Length(s) do begin
    c := Copy(s, i, 1);
    if c <> Chr(2) then begin
      m := Ord(c[1]);
      r := r + Chr( m - i );
    end;
  end;
  result := r;
end;

function SubstParamBlnThn(v, sBln, sThn: string): string;
var
  r, sMMYY, sYYMM, sYYYY, sMMYYYY, sYYYYMM: string;
  sTgl, sDDMM, sDDMMYY, sDDMMYYYY, sYYYYMMDD: string;
  dLastDate: TDateTime;
  iTgl, iBln, iThn: integer;
  Salah: boolean;
begin
  r := UpperCase(v);
  iTgl := 31;
  iBln := StrToInt(sBln);
  iThn := StrToInt(sThn);
  if Pos('MM-1', r)<>0 then begin
    iBln := iBln - 1;
    if iBln = 0 then begin
      iBln := 12;
      iThn := iThn - 1;
    end;
    r := StringReplace(r, 'MM-1', 'MM', [rfReplaceAll, rfIgnoreCase]);
  end;
  Salah := true;
  dLastDate := Date;
  while Salah do begin
    try
      dLastDate := EncodeDate(iThn, iBln, iTgl);
      Salah := false;
    except
      iTgl := iTgl - 1;
    end;
  end;
  sTgl := FormatDateTime('DD', dLastDate);
  sBln := FormatFloat('00', iBln);
  sThn := FormatFloat('0000', iThn);

  sDDMM := sTgl + sBln;
  sDDMMYY := sTgl + sBln + Copy(sThn, 3, 2);
  sDDMMYYYY := sTgl + sBln + sThn;
  sYYYYMMDD := sThn + sBln + sTgl;
  sMMYY := sBln + Copy(sThn, 3, 2);
  sYYMM := Copy(sThn, 3, 2) + sBln;
  sYYYY := sThn;
  sMMYYYY := sBln + sThn;
  sYYYYMM := sThn + sBln;
  r := StringReplace(r, '%DDMM%', sDDMM, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%DDMMYY%', sDDMMYY, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%DDMMYYYY%', sDDMMYYYY, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%YYYYMMDD%', sYYYYMMDD, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%MMYY%', sMMYY, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%YYMM%', sYYMM, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%YYYY%', sYYYY, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%MMYYYY%', sMMYYYY, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%YYYYMM%', sYYYYMM, [rfReplaceAll, rfIgnoreCase]);
  result := r;
end;

function SubstParamKodeUPP(const v, sKodeUPP: string): string;
var
  r: string;
begin
  r := v;
  r := StringReplace(r, '%KODE_UPP%', sKodeUPP, [rfReplaceAll, rfIgnoreCase]);
  r := StringReplace(r, '%KODE_UNIT%', Copy(sKodeUPP,Length(sKodeUPP),1), [rfReplaceAll, rfIgnoreCase]);
  result := r;
end;

procedure OwnerTableOnly(List: TStrings);
var
  i, n: integer;
begin
  n := List.Count;
  for i:=n-1 downto 0 do begin
    if Pos('.', List[i]) <> 0 then begin
      List.Delete(i);
    end;
  end;
end;

function LastDay(y, m: word): word;
var
  d: word;
  dt: TDateTime;
  ok: boolean;
begin
  d := 31;
  ok := false;
  while not ok do begin
    try
      dt := EncodeDate(y,m,d);
      ok := true;
    except
      ok := false;
      d := d - 1;
    end;
  end;
  result := d;
end;

function CommaString(s: string; p: integer): string;
var
  r: string;
  i, n: integer;
  a: array of string;
begin
  n := Pos(',', s);
  if n=0 then begin
    r := s;
  end else begin
    i := 1;
    repeat
      SetLength(a, i);
      a[i-1] := Trim(Copy(s, 1, n-1));
      s := Copy(s, n+1, 256);
      n := Pos(',', s);
      i := i + 1;
    until (n = 0);
    SetLength(a, i);
    a[i-1] := Trim(s);
    if p < Length(a) then begin
      r := a[p];
    end else begin
      r := '';
    end;
  end;
  result := r;
end;

procedure ShowForm(sFormName: string; iTag: integer);
var
  vReff, vReffClass: TFormClass;
  vForm: TForm;
begin
  vReffClass := TFormClass(FindClass('T'+sFormName));
  vForm := TForm(vReffClass.NewInstance);
  TForm(vReff) := TForm(Application.FindComponent(sFormName));
  vForm.Create(Application);
  vForm.Tag := iTag;
  vForm.ShowModal;
  vForm.Free;
end;

procedure CreateMenu(Menu: TMenuItem; Node: TTreeNode; ptrProcedure: TNotifyEvent; AOwner: TComponent);
var
  i, n, t: integer;
  s, sCapt: string;
  xMenu: TMenuItem;
begin
  n := Node.Count;
  for i:=0 to n-1 do begin
    xMenu := TMenuItem.Create(AOwner);
    s := Node.Item[i].Text;
    sCapt := CommaString(s, 0);
    if Copy(sCapt, 1, 2) = '//' then begin
      sCapt := Copy(sCapt, 3, 255);
      xMenu.Enabled := false;
    end;
    if Node.Item[i].ImageIndex = 1 then begin
      xMenu.Enabled := false;
    end;
    xMenu.Caption := sCapt;
    xMenu.Name := 'Menu' + GetMenuKode(Node.Item[i]);
    xMenu.Hint := '[' + xMenu.Name + ']  ' + CommaString(s, 2);
    Menu.Add(xMenu);
    if Node.Item[i].Count > 0 then begin
      CreateMenu(xMenu, Node.Item[i], ptrProcedure, AOwner);
    end else begin
      xMenu.OnClick := ptrProcedure; // FormMain.ExecMenu;
      s := CommaString(s, 1);
      try
        t := StrToInt(s);
      except
        t := 0;
      end;
      xMenu.Tag := t;
    end;
  end;
end;

function GetKodeByTarifDaya(sTarif: string; fDaya: real): string;
var
  sKode: string;
begin
  sKode := 'Unknown';
  if sTarif = 'S1' then begin
    sKode := '1010000000';
  end else if sTarif = 'S2' then begin
    if fDaya <= 450 then begin
      sKode := '1021000000';
    end else if fDaya <= 900 then begin
      sKode := '1031000000';
    end else if fDaya <= 1300 then begin
      sKode := '1041000000';
    end else if fDaya <= 2200 then begin
      sKode := '1051000000';
    end else begin
      sKode := '1061000000';
    end;
  end else if sTarif = 'S3' then begin
    sKode := '1071000000';
  end else if sTarif = 'R1' then begin
    if fDaya <= 450 then begin
      sKode := '2011000000';
    end else if fDaya <= 900 then begin
      sKode := '2021000000';
    end else if fDaya <= 1300 then begin
      sKode := '2031000000';
    end else if fDaya <= 2200 then begin
      sKode := '2041000000';
    end else begin
      sKode := '2050000000';
    end;
  end else if sTarif = 'R2' then begin
    sKode := '2050000000';
  end else if sTarif = 'R3' then begin
    sKode := '2060000000';
  end else if sTarif = 'B1' then begin
    if fDaya <= 450 then begin
      sKode := '3011000000';
    end else if fDaya <= 900 then begin
      sKode := '3021000000';
    end else if fDaya <= 1300 then begin
      sKode := '3031000000';
    end else if fDaya <= 2200 then begin
      sKode := '3041000000';
    end else begin
      sKode := '3051000000';
    end;
  end else if sTarif = 'B2' then begin
    sKode := '3051000000';
  end else if sTarif = 'B3' then begin
    sKode := '3060000000';
  end else if sTarif = 'I1' then begin
    if fDaya <= 450 then begin
      sKode := '4011000000';
    end else if fDaya <= 900 then begin
      sKode := '4021000000';
    end else if fDaya <= 1300 then begin
      sKode := '4031000000';
    end else if fDaya <= 2200 then begin
      sKode := '4041000000';
    end else begin
      sKode := '4051000000';
    end;
  end else if sTarif = 'I2' then begin
    sKode := '4060000000';
{  end else if sTarif = 'I3' then begin
    sKode := '4070000000';
}
  end else if sTarif = 'I4' then begin
    sKode := '4090000000';
  end else if sTarif = 'P1' then begin
    if fDaya <= 450 then begin
      sKode := '5010000000';
    end else if fDaya <= 900 then begin
      sKode := '5020000000';
    end else if fDaya <= 1300 then begin
      sKode := '5030000000';
    end else if fDaya <= 2200 then begin
      sKode := '5040000000';
    end else begin
      sKode := '5050000000';
    end;
  end else if sTarif = 'P2' then begin
    sKode := '5060000000';
  end else if sTarif = 'P3' then begin
    sKode := '5070000000';
  end else if sTarif = 'T' then begin
    sKode := '6010000000';
  end else if sTarif = 'C' then begin
    sKode := '6020000000';
  end else if sTarif = 'M' then begin
    sKode := '6030000000';
  end;
  result := sKode;
end;

function GetKodeByTarifDaya(sTarif: string; fDaya: real; sFlag: string): string;overload;
var
  sKode: string;
begin
  sKode := 'Unknown';
  if (sTarif = 'I3') and (sFlag = '=') then begin
    sKode := '4070000000';
  end else if (sTarif = 'I3') and (sFlag = '>') then begin
    sKode := '4080000000';
  end;
  result := sKode;
end;

//COBA2 pengganti dekode utk Tarfi aja
function GetKodeByTarifDaya(sTarif: string): string;overload;
var
  sKode: string;
begin
  sKode := 'Unknown';
  if sTarif = 'S2' then begin
    sKode := '1010000000';
  end else if sTarif = 'R1' then begin
      sKode := '1060000000';
  end else if sTarif = 'R2' then begin
    sKode := '1070000000';
  end else if sTarif = 'R3' then begin
    sKode := '1080000000';
  end else if sTarif = 'B1' then begin
      sKode := '1010000000';
  end else if sTarif = 'B2' then begin
    sKode := '1020000000';
  end else if sTarif = 'I1' then begin
      sKode := '1030000000';
  end else if sTarif = 'I2' then begin
    sKode := '1040000000';
  end else if sTarif = 'I3' then begin
    sKode := '1050000000';
  end else if sTarif = 'P1' then begin
      sKode := '1090000000';
  end else if sTarif = 'P2' then begin
    sKode := '1100000000';
  end else if sTarif = 'P3' then begin
    sKode := '1120000000';
  end;
  result := sKode;
end;


function BooleanToStr(APar: boolean): string;
begin
  if APar then begin
    Result := 'true';
  end else begin
    Result := 'false';
  end;
end;

function GetMenuKode(Node: TTreeNode): string;
var
  sKode: string;
begin
  sKode := '';
  while true do begin
    if Node.Parent = nil then begin
      sKode := FormatFloat('00', Node.Index + 1) + sKode;
      break;
    end else begin
      sKode := FormatFloat('00', Node.Index + 1) + sKode;
      Node := Node.Parent;
    end;
  end;
  if Trim(sKode) = '' then sKode := '0';
  result := sKode;
end;

function GetUserPass(AUserID: string): string;
var
  sql: TQuery;
  s: string;
begin
  s := '';
  sql := TQuery.Create(nil);
  sql.DatabaseName := 'DB_APP';
  sql.SQL.Text := 'select USERPASS from FUSER where USERKODE = ''' + AuserID + '''';
  try
    sql.Open;
    if not sql.IsEmpty then begin
      s := Decrypt(sql.FieldByName('USERPASS').AsString);
    end;
  except
    s := '';
  end;
  sql.Free;
  Result := s;
end;

function IsUserDBA(AUserID: string): boolean;
var
  sql: TQuery;
  r: boolean;
begin
  r := false;
  sql := TQuery.Create(nil);
  sql.DatabaseName := 'DB_APP';
  sql.SQL.Text := 'select * from FUSERGROUP where GROUPKODE = ''DBA'' and USERKODE = ''' + AuserID + '''';
  try
    sql.Open;
    if not sql.IsEmpty then begin
      r := true;
    end;
  except
    r := false;
  end;
  sql.Free;
  Result := r;
end;

function IsFirstTime: boolean;
var
  sql: TQuery;
  r: boolean;
  u: string;
begin
  r := false;
  sql := TQuery.Create(nil);
  sql.DatabaseName := 'DB_APP';
  sql.SQL.Text := 'select USERKODE from FUSER';
  try
    sql.Open;
    u := sql.FieldByName('USERKODE').AsString;
    if (sql.RecordCount = 1) and (u = 'SUPER') then begin
      r := true;
    end;
  except
    r := false;
  end;
  sql.Free;
  Result := r;
end;

function ChangeUserPass(AUserID, ANewPass: string): boolean;
var
  sql: TQuery;
  s: string;
begin
  s := Encrypt(ANewPass);
  sql := TQuery.Create(nil);
  sql.DatabaseName := 'DB_APP';
  sql.SQL.Text := 'update FUSER set USERPASS = ''' + s + ''' where USERKODE = ''' + AuserID + '''';
  try
    sql.ExecSQL;
    Result := true;
  except
    Result := false;
  end;
  sql.Free;
end;

procedure SaveMenuTo(const AUserID, AFName: string; var AQuery: TQuery);
var
  F: TextFile;
  i, n, d, m: integer;
  s: string;
  qry: TQuery;
begin
  AssignFile(F, AFName);
  Rewrite(F);
  s := AUserID;
  qry := TQuery.Create(nil);
  qry.DatabaseName := 'DB_APP';
  with qry do begin
    Close;
    DatabaseName := 'DB_APP';
    SQL.Text := 'select count(*) as NDisable from FUSERGROUP where userkode = ''' + s + '''';
    try
      Open;
      m := FieldByName('NDisable').AsInteger;
    except
      m := 1;
    end;
  end;
  //qry := AQuery;
  with AQuery do begin
    Close;
    DatabaseName := 'DB_APP';
    SQL.Text :=
      'select ' +
      '  Gm.menukode, Mn.menulevel, Mn.menuitem, ' +
      '  sum(Gm.menudisabled) as menudisabled, ' +
      '  Mn.menutext ' +
      'from ' +
      '  Fgroupmenu Gm, Fmenu Mn ' +
      'where ' +
      '  Gm.menukode = Mn.menukode And ' +
      '  Gm.groupkode in (select groupkode from fusergroup where userkode = ''' + s + ''') ' +
      'group by ' +
      '  Gm.menukode, Mn.menulevel, Mn.menuitem, Mn.menutext ' +
      'order by ' +
      '  Gm.menukode';
    Open;
    DisableControls;
    First;
    while not Eof do begin
      n := FieldByName('MenuLevel').AsInteger;
      d := FieldByName('MenuDisabled').AsInteger;
      s := FieldByName('MenuText').AsString;
      if d = m then begin
        s := '//'+s;
      end;
      for i:=1 to n do begin
        Write(F, Chr(VK_TAB));
      end;
      Writeln(F, s);
      Next;
    end;
    EnableControls;
  end;
  CloseFile(F);
  qry.Free;
end;

function TableToListIDPEL_BLTH(Table1, Table2: TTable): string;
var
  s: string;
begin
  s := '';
  Table1.First;
  while not Table1.Eof do begin
    s := s + Table1.FieldByName('IDPEL').AsString + '=>';
    Table2.First;
    while not Table2.Eof do begin
      s := s + Table2.FieldByName('BLTH').AsString;
      Table2.Next;
      if not Table2.Eof then begin
        s := s + ',';
      end;
    end;
    Table1.Next;
    if not Table1.Eof then begin
      s := s + '; ';
    end;
  end;
  Result := s;
end;

function ParseIDPEL_BLTH(var AList: string; var AIdpel, ABlth: TStrings): boolean;
var
  r: boolean;
  p1, p2: integer;
  s, s1, s2: string;
begin
  // IDPEL1=>BLTH1,BLTH2; IDPEL2=>BLTH1
  r := false;
  AList := Trim(AList);
  if AList <> '' then begin
    AIdpel.Clear;
    ABlth.Clear;
    p1 := Pos(';', AList);
    if p1 <> 0 then begin
      s := Copy(AList, 1, p1-1);
      AList := Copy(AList, p1+1, Length(AList));
    end else begin
      s := AList;
      AList := '';
    end;
    p2 := Pos('=>', s);
    s1 := Copy(s, 1, p2-1);
    s2 := Copy(s, p2+2, Length(s));
    AIdpel.Add(s1);
    ABlth.CommaText := s2;
    r := true;
  end;
  Result := r;
end;

procedure ListToTableIDPEL_BLTH(AList: string; Table1, Table2: TTable);
var
  s: string;
  Idpel, Blth: TStrings;
  i, n, j, m: integer;
begin
  s := AList;
  Idpel := TStringList.Create;
  Blth := TStringList.Create;
  try
    while ParseIDPEL_BLTH(s, Idpel, Blth) do begin
      n := Idpel.Count;
      m := Blth.Count;
      for i:=0 to n-1 do begin
        Table1.Append;
        Table1.FieldByName('IDPEL').AsString := Idpel.Strings[i];
        try
          Table1.Post;
        except
          Table1.Cancel;
        end;
        for j:=0 to m-1 do begin
          Table2.Append;
          Table2.FieldByName('BLTH').AsString := Blth.Strings[j];
          try
            Table2.Post;
          except
            Table2.Cancel;
          end;
        end;
      end;
    end;
    Table1.First;
  finally
    Idpel.Free;
    Blth.Free;
  end;
end;

function DaftarToListIn(ADaftar: string): string;
var
  s, r, sId, sBl: string;
  Idpel, Blth: TStrings;
  i, n, j, m: integer;
begin
  r := '';
  s := ADaftar;
  Idpel := TStringList.Create;
  Blth := TStringList.Create;
  try
    while ParseIDPEL_BLTH(s, Idpel, Blth) do begin
      n := Idpel.Count;
      m := Blth.Count;
      for i:=0 to n-1 do begin
        sId := Idpel.Strings[i];
        for j:=0 to m-1 do begin
          sBl := Blth.Strings[j];
          r := r + ',''' + sId + sBl + '''';
          //r := r + ',' + sId + sBl;
        end;
      end;
    end;
  finally
    Idpel.Free;
    Blth.Free;
  end;
  Result := Copy(r,2,Length(r));
end;

function GenerateNamaFile(ATipe1, ATipe2: integer; ADir, AAPJ, AUPJ: string; ATgl1, ATgl2: TDateTime; AInc: boolean): string;
var
  s, d, f, x: string;
  i: integer;
begin
  if Copy(ADir, Length(ADir), 1) <> '\' then begin
    ADir := ADir + '\';
  end;
  d := ADir + AAPJ + '\' + AUPJ + '\';
  case ATipe1 of
    1 : begin
          d := d + 'SOREK\';
          x := '.SO';
        end;
    2 : begin
          d := d + 'SOREK\';
          x := '.SO';
        end;
    3 : begin
          d := d + 'SOREK\';
          x := '.SU';
        end;
    4 : begin
          d := d + 'DPH\';
          x := '.PH';
        end;
    5 : begin
          d := d + 'DPH\';
          x := '.PN';
        end;
    6 : begin
          d := d + 'DKRP\';
          x := '.KP';
        end;
    7 : begin
          d := d + 'DKRP\';
          x := '.PR';
        end;
    8 : begin
          d := d + 'DBP\';
          x := '.BP';
        end;
    9 : begin
          d := d + 'DHP\';
          x := '.HP';
        end;
    10: begin
          d := d + 'DPH\';
          x := '.PH';
        end;
  end;
  f := AUPJ + FormatDateTime('ddmmyy', ATgl1) + x;
  s := d + f;
  if ATipe1 = 1 then begin
    s := AddFileName(s, '_DPP');
  end else if ATipe1 = 10 then begin
    s := AddFileName(s, '_SOREK_MINUS_TGK');
  end;
  if ATipe2 = 1 then begin
    s := AddFileName(s, '_'+FormatDateTime('ddmmyy', ATgl2)+'_OPNAME');
  end else if ATipe2 = 2 then begin
    s := AddFileName(s, '_IDPEL');
  end;
  f := s;
  i := 1;
  s := f + IntToStr(i);
  while AInc and FileExists(s) do begin
    i := i + 1;
    if i > 9 then begin
      s := f + 'x';
      break;
    end else begin
      s := f + IntToStr(i);
    end;
  end;
  Result := s;
end;

function CreateSubDir(AFile, ASubDir: string): string;
var
  sFile, sDir: string;
begin
  sFile := ExtractFileName(AFile);
  sDir := ExtractFilePath(AFile);
  sDir := sDir + ASubDir;
  if not DirectoryExists(sDir) then begin
    ForceDirectories(sDir);
  end;
  result := sDir + '\' + sFile;
end;

function AddFileName(AName, AAdd: string): string;
var
  s, x: string;
  p: integer;
begin
  p := Pos('.', AName);
  x := ExtractFileExt(AName);
  s := Copy(AName, 1, p-1);
  Result := s + AAdd + x;
end;

function ForceFileName(const AFName: string): boolean;
var
  d: string;
begin
{
  s := FileListBoxSorek.FileName;    // d:/x/y/f1.ext
  s2 := CreateSubDir(s, 'Proses');   // d:/x/y/proses/f1.ext
  s := AddFileName(s, '_PRS');
  s := CreateSubDir(s, 'Proses');
}
  Result := true;
  d := ExtractFilePath(AFName);
  if not DirectoryExists(d) then begin
    try
      ForceDirectories(d);
      Result := true;
    except
      Result := false;
    end;
  end;
end;

function GetTrueFileName(const AFName: string): string;
begin
  Result := ExpandFileName(AFName);
end;

function MyInfo(AMsg: string): integer;
begin
  Result := MyMessageDlg(AMsg, mtInformation, [mbOk], 0);
end;

function MyWarning(AMsg: string): integer;
begin
  Result := MyMessageDlg(AMsg, mtWarning, [mbOk], 0);
end;

function MyError(AMsg: string): integer;
begin
  Result := MyMessageDlg(AMsg, mtError, [mbOk], 0);
end;

function MyConfirm(AMsg: string; Buttons: TMsgDlgButtons): integer;
begin
  Result := MyMessageDlg(AMsg, mtConfirmation, Buttons, 0);
end;

function HariTglJam(ADateTime: TDateTime): string;
begin
  Result := FormatDateTime('dddd, dd-mm-yyyy hh:nn:ss', ADateTime);
end;

function HariTgl(ADateTime: TDateTime): string;
begin
  Result := FormatDateTime('dddd, dd-mm-yyyy', ADateTime);
end;

function GetIndexHariOfMinggu(ANamaHari: string): integer;
var
  i: integer;
  s: TStrings;
begin
  s := TStringList.Create;
  try
    s.CommaText := 'MINGGU,SENIN,SELASA,RABU,KAMIS,JUMAT,SABTU';
    i := s.IndexOf(UpperCase(ANamaHari)) + 1;
  finally
    s.Free;
  end;
  Result := i;
end;

function GetIndexHariOfBulan(ATgl: string): integer;
var
  i: integer;
  s: string;
begin
  s := UpperCase(ATgl);
  if s = 'AKHIR BULAN' then begin
    i := 0;
  end else begin
    i := StrToInt(s);
  end;
  Result := i;
end;

function GetDateMingguan(ANamaHari: string): TDateTime;
var
  d: TDateTime;
  i: integer;
  wYear, wMonth, wDay: word;
begin
  DecodeDate(Now, wYear, wMonth, wDay);
  i := GetIndexHariOfMinggu(ANamaHari);
  d := EncodeDate(wYear, wMonth, wDay);
  while DayOfWeek(d) <> i do begin
    wDay := wDay + 1;
    d := EncodeDate(wYear, wMonth, wDay);
  end;
  Result := d;
end;

function GetDateBulanan(ADate: TDateTime; ATgl: string): TDateTime;
var
  d: TDateTime;
  wYear, wMonth, wDay: word;
begin
  DecodeDate(ADate, wYear, wMonth, wDay);
  wDay := GetIndexHariOfBulan(ATgl);
  if wDay = 0 then begin
    wDay := LastDay(wYear, wMonth);
  end;
  d := EncodeDate(wYear, wMonth, wDay);
  Result := d;
end;

procedure ParseTipeDanNamaFile(const AFileName: string; var ft, fn: string);
var
  s: string;
begin
  // AFileName = C:\SIP3\BANDUNG\53551\SOREK\53551011004.SO1
  fn := ExtractFileName(AFileName);
  // fn = 53551011004.SO1
  s := ExtractFilePath(AFileName);
  // s = C:\SIP3\BANDUNG\53551\SOREK\
  s := Copy(s, 1, Length(s)-1);
  // s = C:\SIP3\BANDUNG\53551\SOREK
  s := Copy(s, RPos('\', s)+1, 100);
  // s = SOREK
  ft := s;
end;

function FtpConcatDir(ADir1, ADir2: string): string;
var
  s: string;
begin
  s := ADir1;
  s := StringReplace(s, '\', '/', [rfReplaceAll, rfIgnoreCase]);
  if (StrRight(s, 1) <> '/') and (StrLeft(ADir2, 1) <> '/') then begin
    s := s + '/';
  end;
  if ADir2 <> '' then begin
    s := s + ADir2;
    s := StringReplace(s, '\', '/', [rfReplaceAll, rfIgnoreCase]);
  end;
  if (StrRight(s, 1) <> '/') then begin
    s := s + '/';
  end;
  Result := s;
end;

function FtpConcatDirFile(ADir, AFile: string): string;
var
  s: string;
begin
  s := ADir;
  s := StringReplace(s, '\', '/', [rfReplaceAll, rfIgnoreCase]);
  if (StrRight(s, 1) <> '/') and (StrLeft(AFile, 1) <> '/') then begin
    s := s + '/';
  end;
  if AFile <> '' then begin
    s := s + AFile;
    s := StringReplace(s, '\', '/', [rfReplaceAll, rfIgnoreCase]);
  end;
  Result := s;
end;

function ExtractFTPFileName(AFileName: string): string;
var
  s: string;
begin
  s := StringReplace(AFileName, '/', '\', [rfReplaceAll, rfIgnoreCase]);
  s := ExtractFileName(s);
  result := s;
end;

function ExtractFTPFilePath(AFileName: string): string;
var
  s: string;
begin
  s := StringReplace(AFileName, '/', '\', [rfReplaceAll, rfIgnoreCase]);
  s := ExtractFilePath(s);
  s := StringReplace(s, '\', '/', [rfReplaceAll, rfIgnoreCase]);
  result := s;
end;

function MyGetLocalFileSize(AFile: string): Longint;
var
  f: file of Byte;
  size : Longint;
begin
  AssignFile(f, AFile);
  Reset(f);
  size := FileSize(f);
  CloseFile(f);
  result := size; // + 10;
end;

function RenameFileExt(AName, ANewExt: string): string;
var
  AOldExt: string;
begin
  AOldExt := Copy(AName, Pos('.', AName), 3);
  Result := StringReplace(AName, AOldExt, ANewExt, [rfIgnoreCase]);
end;

function GetNearestSunday(ADate: TDateTime): TDateTime;
var
  d: TDateTime;
begin
  d := ADate;
  // 1 = Sunday = Minggu = Ahad = Wahid
  while DayOfWeek(d) <> 1 do begin
    d := d - 1;
  end;
  Result := d;
end;

function MyEmptyTable(ATable: TTable): boolean;
begin
  Result := false;
  with ATable do begin
    Close;
    Exclusive := true;
    try
      try
        Open;
        EmptyTable;
        Result := true;
      except
        Result := false;
      end;
    finally
      Close;
      Exclusive := false;
      Open;
    end;
  end;
end;

function IsEqualDayOfMonth(ADate1, ADate2: TDateTime): boolean;
begin
  Result := false;
  if IsLastDate(ADate1) then begin
    if IsLastDate(ADate2) then begin
      Result := true;
    end;
  end else begin
    if DayOfMonth(ADate1) = DayOfMonth(ADate2) then begin
      Result := true;
    end;
  end;
end;

function DayOfMonth(ADate: TDateTime): integer;
begin
  Result := StrToInt(FormatDateTime('DD', ADate));
end;

function LastDate(y, m: word): TDateTime;
begin
  Result := EncodeDate(y, m, LastDay(y, m));
end;

function IsLastDate(ADate: TDateTime): boolean;
var
  y, m, d: word;
begin
  DecodeDate(ADate, y, m, d);
  Result := (ADate = LastDate(y,m));
end;

function DayToDate(ADay: integer; ADate: TDateTime): TDateTime;
var
  wYear, wMonth, wDay: word;
begin
  DecodeDate(ADate, wYear, wMonth, wDay);
  Result := EncodeDate(wYear, wMonth, ADay);
end;

function DateOnly(ADate: TDateTime): TDateTime;
var
  wYear, wMonth, wDay: word;
begin
  DecodeDate(ADate, wYear, wMonth, wDay);
  Result := EncodeDate(wYear, wMonth, wDay);
end;

function GetMonth(AMonth: string): integer;
const
  arMonth: array [1..12] of string = ('JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOP', 'DEC');
var
  s: string;
  i, n: integer;
begin
  n := 0;
  s := UpperCase(AMonth);
  for i:=1 to 12 do begin
    if arMonth[i] = s then begin
      n := i;
      break;
    end;
  end;
  Result := n;
end;

function MyMoveFile(ASrc, ADes: string): boolean;
var
  d: string;
begin
  d := ExtractFilePath(ADes);
  if not DirectoryExists(d) then begin
    ForceDirectories(d);
  end;
  Result := RenameFile(ASrc, ADes);
end;

end.
