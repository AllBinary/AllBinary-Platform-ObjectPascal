{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
unit GamePersistanceStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGamePersistanceStrings = class(TObject)
  public
    SAVED_GAME_RECORD_ID: string;
    SAVED_GAME_CONFIGURATION_RECORD_ID: string;
    DEFAULT_INPUT_MAPPING_RECORD_ID: string;
    SAVED_INPUT_CONFIGURATION_RECORD_ID: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGamePersistanceStrings;
    class function abRead_instance: TGamePersistanceStrings; static;
    class property instance: TGamePersistanceStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGamePersistanceStrings; static;
  end;

implementation

{AB:CODE}

procedure TGamePersistanceStrings.InitFields;
begin
  Self.SAVED_GAME_RECORD_ID := '_SG';
  Self.SAVED_GAME_CONFIGURATION_RECORD_ID := '_SGC';
  Self.DEFAULT_INPUT_MAPPING_RECORD_ID := '_DIM';
  Self.SAVED_INPUT_CONFIGURATION_RECORD_ID := '_SIC';
end;
class procedure TGamePersistanceStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGamePersistanceStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGamePersistanceStrings.abRead_instance: TGamePersistanceStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGamePersistanceStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGamePersistanceStrings.getInstance: TGamePersistanceStrings;
begin
        Exit(TGamePersistanceStrings.instance);
end;

function abConstructTGamePersistanceStrings: TObject;
begin
  Result := TGamePersistanceStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGamePersistanceStrings, 'org.allbinary.game.configuration.persistance.GamePersistanceStrings', @abConstructTGamePersistanceStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGamePersistanceStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.persistance.GamePersistanceStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

