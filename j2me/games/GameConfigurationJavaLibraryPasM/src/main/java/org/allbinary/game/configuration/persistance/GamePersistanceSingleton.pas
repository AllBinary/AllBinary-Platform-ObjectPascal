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
unit GamePersistanceSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, KeyValuePersistance;

type
  {AB:TYPES}
  TGamePersistanceSingleton = class(TKeyValuePersistance)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_GAME_PERSISTANCE: TGamePersistanceSingleton;
    class function abRead_GAME_PERSISTANCE: TGamePersistanceSingleton; static;
    class property GAME_PERSISTANCE: TGamePersistanceSingleton read abRead_GAME_PERSISTANCE write abValue_GAME_PERSISTANCE;
        class function getInstance: TGamePersistanceSingleton; static;
        constructor Create;
  end;

implementation
uses
  GamePersistanceStrings;


{AB:CODE}
class procedure TGamePersistanceSingleton.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_GAME_PERSISTANCE := TGamePersistanceSingleton.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGamePersistanceSingleton.abRead_GAME_PERSISTANCE: TGamePersistanceSingleton;
begin
  abInitStatics();
  Result := abValue_GAME_PERSISTANCE;
end;

    

class function TGamePersistanceSingleton.getInstance: TGamePersistanceSingleton;
begin
        Exit(TGamePersistanceSingleton.GAME_PERSISTANCE);
end;
    

constructor TGamePersistanceSingleton.Create;
begin
        inherited Create(TGamePersistanceStrings.getInstance().SAVED_GAME_RECORD_ID);
end;

function abConstructTGamePersistanceSingleton: TObject;
begin
  Result := TGamePersistanceSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGamePersistanceSingleton, 'org.allbinary.game.configuration.persistance.GamePersistanceSingleton', @abConstructTGamePersistanceSingleton);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGamePersistanceSingleton.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.persistance.GamePersistanceSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

