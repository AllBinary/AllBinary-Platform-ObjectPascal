// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
unit MultiPlayerGameFeatureFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TMultiPlayerGameFeatureFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMultiPlayerGameFeatureFactory;
    class function abRead_instance: TMultiPlayerGameFeatureFactory; static;
    class property instance: TMultiPlayerGameFeatureFactory read abRead_instance;
        class function getInstance: TMultiPlayerGameFeatureFactory; static;
        constructor Create;
        procedure addCommands(anyType: TObject); virtual;
  end;

implementation
uses
  Canvas, GameCommandsFactory;


{AB:CODE}
class procedure TMultiPlayerGameFeatureFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMultiPlayerGameFeatureFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMultiPlayerGameFeatureFactory.abRead_instance: TMultiPlayerGameFeatureFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TMultiPlayerGameFeatureFactory.getInstance: TMultiPlayerGameFeatureFactory;
begin
        Exit(TMultiPlayerGameFeatureFactory.instance);
end;
    

constructor TMultiPlayerGameFeatureFactory.Create;
begin
    inherited Create;
end;
    

procedure TMultiPlayerGameFeatureFactory.addCommands(anyType: TObject);
var
  gameCommandsFactory_: TGameCommandsFactory;
  canvas_: TCanvas;
begin
        gameCommandsFactory_ := TGameCommandsFactory.getInstance();
        canvas_ := TCanvas(TJava.ToObject(anyType));
        canvas_.addCommand(gameCommandsFactory_.QUIT_COMMAND);
end;

function abConstructTMultiPlayerGameFeatureFactory: TObject;
begin
  Result := TMultiPlayerGameFeatureFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMultiPlayerGameFeatureFactory, 'org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory', @abConstructTMultiPlayerGameFeatureFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMultiPlayerGameFeatureFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

