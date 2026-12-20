// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
unit NullDisplayable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Canvas, Graphics, BaseGameStatistics;

type
  {AB:TYPES}
  // J2MEForJ2ME
  TNullDisplayable = class(TCanvas)
  public
    baseGameStatistics: TBaseGameStatistics;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNullDisplayable;
    class function abRead_SINGLETON: TNullDisplayable; static;
    class property SINGLETON: TNullDisplayable read abRead_SINGLETON;
    procedure InitFields;
        class function getInstance: TNullDisplayable; static;
        constructor Create;
        procedure paint(graphics_: TGraphics); override;
  end;

implementation
uses
  GameStatisticsFactory;


{AB:CODE}

procedure TNullDisplayable.InitFields;
begin
  Self.baseGameStatistics := TGameStatisticsFactory.getInstance();
end;
class procedure TNullDisplayable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNullDisplayable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullDisplayable.abRead_SINGLETON: TNullDisplayable;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TNullDisplayable.getInstance: TNullDisplayable;
begin
        Exit(TNullDisplayable.SINGLETON);
end;
    

constructor TNullDisplayable.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TNullDisplayable.paint(graphics_: TGraphics);
begin
        Self.baseGameStatistics.nextRefresh();
end;

function abConstructTNullDisplayable: TObject;
begin
  Result := TNullDisplayable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullDisplayable, 'org.allbinary.game.displayable.canvas.NullDisplayable', @abConstructTNullDisplayable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullDisplayable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.NullDisplayable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

