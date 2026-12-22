unit Aul2AudioDataTriggerDebug;

// データ要求の切り替えや異常をDebugビルドのデバッガへ通知する。
interface

{$IFDEF DEBUG}
// コンポーネント名と診断メッセージをデバッガへ送る。
procedure DataTriggerDebugLog(const Source, Text: string);
{$ENDIF}

implementation

{$IFDEF DEBUG}
uses
  Winapi.Windows,
  System.SysUtils;

procedure DataTriggerDebugLog(const Source, Text: string);
var
  Line: string;
begin
  Line := FormatDateTime('yyyy-mm-dd hh:nn:ss.zzz', Now) + ' [' + Source + '] ' + Text;
  OutputDebugString(PChar(Line));
end;
{$ENDIF}

end.
