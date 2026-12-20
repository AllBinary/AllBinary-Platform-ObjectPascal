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
// package org.allbinary.game.configuration.persistance
unit GameConfigurationPersistanceSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, KeyValuePersistance;

type
  {AB:TYPES}
  TGameConfigurationPersistanceSingleton = class(TKeyValuePersistance)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_GAME_PERSISTANCE: TGameConfigurationPersistanceSingleton;
    class function abRead_GAME_PERSISTANCE: TGameConfigurationPersistanceSingleton; static;
    class property GAME_PERSISTANCE: TGameConfigurationPersistanceSingleton read abRead_GAME_PERSISTANCE write abValue_GAME_PERSISTANCE;
        class function getInstance: TGameConfigurationPersistanceSingleton; static;
        constructor Create;
  end;

implementation
uses
  GamePersistanceStrings;


{AB:CODE}
class procedure TGameConfigurationPersistanceSingleton.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_GAME_PERSISTANCE := TGameConfigurationPersistanceSingleton.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameConfigurationPersistanceSingleton.abRead_GAME_PERSISTANCE: TGameConfigurationPersistanceSingleton;
begin
  abInitStatics();
  Result := abValue_GAME_PERSISTANCE;
end;

    

class function TGameConfigurationPersistanceSingleton.getInstance: TGameConfigurationPersistanceSingleton;
begin
        Exit(TGameConfigurationPersistanceSingleton.GAME_PERSISTANCE);
end;
    

constructor TGameConfigurationPersistanceSingleton.Create;
begin
        inherited Create(TGamePersistanceStrings.getInstance().SAVED_GAME_CONFIGURATION_RECORD_ID);
end;

function abConstructTGameConfigurationPersistanceSingleton: TObject;
begin
  Result := TGameConfigurationPersistanceSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameConfigurationPersistanceSingleton, 'org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton', @abConstructTGameConfigurationPersistanceSingleton);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameConfigurationPersistanceSingleton.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

