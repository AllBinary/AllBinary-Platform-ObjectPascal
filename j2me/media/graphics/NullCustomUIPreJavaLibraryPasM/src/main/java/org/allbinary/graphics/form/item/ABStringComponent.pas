// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
unit ABStringComponent;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicColor;

type
  {AB:TYPES}
  TABStringComponent = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_STRING_COMPONENT: TABStringComponent;
    class function abRead_NULL_STRING_COMPONENT: TABStringComponent; static;
    class property NULL_STRING_COMPONENT: TABStringComponent read abRead_NULL_STRING_COMPONENT;
        function getBackgroundBasicColor: TBasicColor; virtual;
        constructor Create(backgroundBasicColor: TBasicColor; foregroundBasicColor: TBasicColor);
        function getForegroundBasicColor: TBasicColor; virtual;
        procedure setForegroundBasicColor(foregroundBasicColor: TBasicColor); virtual;
  end;

implementation
uses
  BasicColorFactory;


{AB:CODE}
class procedure TABStringComponent.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_STRING_COMPONENT := TABStringComponent.Create(TBasicColorFactory.getInstance().BLACK, TBasicColorFactory.getInstance().WHITE);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TABStringComponent.abRead_NULL_STRING_COMPONENT: TABStringComponent;
begin
  abInitStatics();
  Result := abValue_NULL_STRING_COMPONENT;
end;

    

function TABStringComponent.getBackgroundBasicColor: TBasicColor;
begin
        Exit(TBasicColorFactory.getInstance().WHITE);
end;
    

constructor TABStringComponent.Create(backgroundBasicColor: TBasicColor; foregroundBasicColor: TBasicColor);
begin
    inherited Create;
end;
    

function TABStringComponent.getForegroundBasicColor: TBasicColor;
begin
        Exit(TBasicColorFactory.getInstance().WHITE);
end;
    

procedure TABStringComponent.setForegroundBasicColor(foregroundBasicColor: TBasicColor);
begin
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TABStringComponent, 'org.allbinary.graphics.form.item.ABStringComponent', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TABStringComponent.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.form.item.ABStringComponent', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

