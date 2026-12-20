{

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
}
// Generated Code Do Not Modify
// package org.allbinary.game.configuration
unit GameSpeed;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGameSpeed = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameSpeed;
    class function abRead_instance: TGameSpeed; static;
    class property instance: TGameSpeed read abRead_instance;
    constructor Create;
        function getSpeed: Integer;
        function getDelay: Integer;
        class function getInstance: TGameSpeed; static;
  end;

implementation
uses
  GameConfigurationCentral, GameConfiguration;


{AB:CODE}
class procedure TGameSpeed.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameSpeed.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameSpeed.abRead_instance: TGameSpeed;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameSpeed.Create;
begin
  inherited Create;
end;
    

function TGameSpeed.getSpeed: Integer;
var
  speedGameConfiguration: TGameConfiguration;
begin
        speedGameConfiguration := TGameConfigurationCentral.getInstance().SPEED;
        Exit(((((speedGameConfiguration.getMaxValue())) - ((speedGameConfiguration.getValue()))) + (1)));
end;
    

function TGameSpeed.getDelay: Integer;
var
  speedGameConfiguration: TGameConfiguration;
begin
        speedGameConfiguration := TGameConfigurationCentral.getInstance().SPEED;
        Exit((19) * ((((speedGameConfiguration.getMaxValue())) - ((speedGameConfiguration.getValue())))));
end;
    

class function TGameSpeed.getInstance: TGameSpeed;
begin
        Exit(TGameSpeed.instance);
end;

function abConstructTGameSpeed: TObject;
begin
  Result := TGameSpeed.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameSpeed, 'org.allbinary.game.configuration.GameSpeed', @abConstructTGameSpeed);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameSpeed.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.GameSpeed', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

