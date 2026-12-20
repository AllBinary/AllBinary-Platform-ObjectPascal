// Generated Code Do Not Modify
// package org.allbinary.graphics.form
unit ScreenInfo;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TScreenInfo = class(TObject)
  public
    SMALL_WIDTH: Integer;
    SMALL_HEIGHT: Integer;
    MEDIUM_WIDTH: Integer;
    MEDIUM_HEIGHT: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TScreenInfo;
    class function abRead_instance: TScreenInfo; static;
    class property instance: TScreenInfo read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TScreenInfo; static;
  end;

implementation

{AB:CODE}

procedure TScreenInfo.InitFields;
begin
  Self.SMALL_WIDTH := 320;
  Self.SMALL_HEIGHT := 240;
  Self.MEDIUM_WIDTH := 800;
  Self.MEDIUM_HEIGHT := 600;
end;
class procedure TScreenInfo.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TScreenInfo.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TScreenInfo.abRead_instance: TScreenInfo;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TScreenInfo.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TScreenInfo.getInstance: TScreenInfo;
begin
        Exit(TScreenInfo.instance);
end;

function abConstructTScreenInfo: TObject;
begin
  Result := TScreenInfo.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScreenInfo, 'org.allbinary.graphics.form.ScreenInfo', @abConstructTScreenInfo);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TScreenInfo.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.form.ScreenInfo', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

