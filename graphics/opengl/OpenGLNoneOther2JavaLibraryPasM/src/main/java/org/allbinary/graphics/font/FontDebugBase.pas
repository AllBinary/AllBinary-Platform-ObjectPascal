// Generated Code Do Not Modify
// package org.allbinary.graphics.font
unit FontDebugBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Font, StringMaker;

type
  {AB:TYPES}
  // OpenGLNoneOther2JavaLibrary
  TFontDebugBase = class(TObject)
  public
    SET_FONT: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceBase: TFontDebugBase;
    class function abRead_instanceBase: TFontDebugBase; static;
    class property instanceBase: TFontDebugBase read abRead_instanceBase;
    procedure InitFields;
    constructor Create;
        class function getInstance: TFontDebugBase; static;
        procedure debugMetrics(currentFont: TFont; convertedTextSize: Single; displayMetrics: TObject; stringBuffer: TStringMaker); virtual;
        procedure debugDpi(densityDpi: Integer; stringBuffer: TStringMaker); virtual;
        procedure debugDimension(currentFont: TFont; convertedTextSize: Single; longestDimensionTotalPixels: Integer; stringBuffer: TStringMaker); virtual;
  end;

implementation

{AB:CODE}

procedure TFontDebugBase.InitFields;
begin
  Self.SET_FONT := 'setFont';
end;
class procedure TFontDebugBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceBase := TFontDebugBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TFontDebugBase.abRead_instanceBase: TFontDebugBase;
begin
  abInitStatics();
  Result := abValue_instanceBase;
end;


constructor TFontDebugBase.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TFontDebugBase.getInstance: TFontDebugBase;
begin
        Exit(TFontDebugBase.instanceBase);
end;
    

procedure TFontDebugBase.debugMetrics(currentFont: TFont; convertedTextSize: Single; displayMetrics: TObject; stringBuffer: TStringMaker);
begin
end;
    

procedure TFontDebugBase.debugDpi(densityDpi: Integer; stringBuffer: TStringMaker);
begin
end;
    

procedure TFontDebugBase.debugDimension(currentFont: TFont; convertedTextSize: Single; longestDimensionTotalPixels: Integer; stringBuffer: TStringMaker);
begin
end;

function abConstructTFontDebugBase: TObject;
begin
  Result := TFontDebugBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFontDebugBase, 'org.allbinary.graphics.font.FontDebugBase', @abConstructTFontDebugBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TFontDebugBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.font.FontDebugBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

