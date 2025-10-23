unit UnitMyStrings;

interface

function ParseText(ATeks, ASign: string; APos: integer): string;

function StrLeft(sTeks: string; nLebar: integer): string;
function StrRight(sTeks: string; nLebar: integer): string;
function StrSub(sTeks: string; nPos, nLebar: integer): string;
function RPos(sSub, sStr: string): integer;

function PadL(sTeks: string; nLebar: integer; cIsi: char): string;
function PadR(sTeks: string; nLebar: integer; cIsi: char): string;
function PadC(sTeks: string; nLebar: integer; cIsi: char): string;

function LPad(sTeks: string; nLebar: integer; cIsi: char): string;
function RPad(sTeks: string; nLebar: integer; cIsi: char): string;

function GarisAtas(cIsi: char; nLebar: integer): string;
function GarisTengah(cIsi: char; nLebar: integer): string;
function GarisBawah(cIsi: char; nLebar: integer): string;
function Space(nLebar: integer): string;
function GetRealValue(s: string): string;

implementation

uses SysUtils, UDM, UFutama;

function LPad(sTeks: string; nLebar: integer; cIsi: char): string;
begin
  Result := PadL(sTeks, nLebar, cIsi);
end;

function PadL(sTeks: string; nLebar: integer; cIsi: char): string;
var
  nLen: integer;
begin
  Result := sTeks;
  nLen := Length(sTeks);
  if nLen < nLebar then begin
    Result := StringOfChar(cIsi, nLebar - nLen) + sTeks;
  end;
end;

function RPad(sTeks: string; nLebar: integer; cIsi: char): string;
begin
  Result := PadR(sTeks, nLebar, cIsi);
end;

function PadR(sTeks: string; nLebar: integer; cIsi: char): string;
var
  nLen: integer;
begin
  Result := sTeks;
  nLen := Length(sTeks);
  if nLen < nLebar then begin
    Result := sTeks + StringOfChar(cIsi, nLebar - nLen);
  end;
end;

function PadC(sTeks: string; nLebar: integer; cIsi: char): string;
var
  nLen: integer;
begin
  Result := sTeks;
  nLen := Length(sTeks);
  if nLen < nLebar then begin
    Result := StringOfChar(cIsi, (nLebar - nLen) div 2) + sTeks + StringOfChar(cIsi, (nLebar - nLen) div 2);
  end;
end;

function GarisAtas(cIsi: char; nLebar: integer): string;
begin
  result := '/' + StringOfChar(cIsi, nLebar - 2) + '\';
end;

function GarisTengah(cIsi: char; nLebar: integer): string;
begin
  result := '|' + StringOfChar(cIsi, nLebar - 2) + '|';
end;

function GarisBawah(cIsi: char; nLebar: integer): string;
begin
  result := '\' + StringOfChar(cIsi, nLebar - 2) + '/';
end;

function Space(nLebar: integer): string;
begin
  result := StringOfChar(' ', nLebar);
end;

function StrLeft(sTeks: string; nLebar: integer): string;
begin
  result := Copy(sTeks, 1, nLebar);
end;

function StrRight(sTeks: string; nLebar: integer): string;
begin
  result := Copy(sTeks, Length(sTeks)-nLebar+1, nLebar);
end;

function StrSub(sTeks: string; nPos, nLebar: integer): string;
begin
  result := Copy(sTeks, nPos, nLebar);
end;

function RPos(sSub, sStr: string): integer;
var
  s: string;
  i, n: integer;
begin
  s := sStr;
  sSub := UpperCase(sSub);
  n := Length(s);
  result := 0;
  for i:=n downto 1 do begin
    s := Copy(sStr, i, Length(sSub));
    if (s = sSub) then begin
      result := i;
      break;
    end;
  end;
end;

function GetRealValue(s: string): string;
begin
  s := StringReplace(s, '.', '', [rfReplaceAll, rfIgnoreCase]);
  s := StringReplace(s, ',', '', [rfReplaceAll, rfIgnoreCase]);
  if s='' then s:='0';
  s := FormatFloat('00000000000000000000', StrToFloat(s));
  result := s;
end;

function ParseText(ATeks, ASign: string; APos: integer): string;
var
  s: string;
  n, l: integer;
begin
  s := '';
  n := Pos(ASign, ATeks);
  l := Length(ASign);
  if n <> 0 then begin
    if APos = 0 then begin
      s := Trim(Copy(ATeks, 1, n-1));
    end else begin
      s := Trim(Copy(ATeks, n+l, Length(ATeks)));
    end;
  end;
  result := s;
end;

end.
