{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit SensorActionFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, SensorAction;

type
  {AB:TYPES}
  TSensorActionFactory = class(TObject)
  public
    ATTACK: TSensorAction;
    EVADE: TSensorAction;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSensorActionFactory;
    class function abRead_instance: TSensorActionFactory; static;
    class property instance: TSensorActionFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TSensorActionFactory; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TSensorActionFactory.InitFields;
begin
  Self.ATTACK := TSensorAction.Create('Attack');
  Self.EVADE := TSensorAction.Create('Evade');
end;
class procedure TSensorActionFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSensorActionFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSensorActionFactory.abRead_instance: TSensorActionFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TSensorActionFactory.getInstance: TSensorActionFactory;
begin
        Exit(TSensorActionFactory.instance);
end;
    

constructor TSensorActionFactory.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTSensorActionFactory: TObject;
begin
  Result := TSensorActionFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSensorActionFactory, 'org.allbinary.game.layer.SensorActionFactory', @abConstructTSensorActionFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSensorActionFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.SensorActionFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

