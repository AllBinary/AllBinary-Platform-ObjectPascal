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
// package org.allbinary.game
unit GameInfoData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGameInfoData = class(TObject)
  public
    GAME_TYPE: string;
    GAME_MODE: string;
    PLAYER_TYPE: string;
    HIGHEST_LEVEL: string;
    CURRENT_LEVEL: string;
    SOFTWARE_INFORMATION: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameInfoData;
    class function abRead_instance: TGameInfoData; static;
    class property instance: TGameInfoData read abRead_instance;
    procedure InitFields;
        class function getInstance: TGameInfoData; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TGameInfoData.InitFields;
begin
  Self.GAME_TYPE := 'GAME_TYPE';
  Self.GAME_MODE := 'GAME_MODE';
  Self.PLAYER_TYPE := 'PLAYER_TYPE';
  Self.HIGHEST_LEVEL := 'HIGHEST_LEVEL';
  Self.CURRENT_LEVEL := 'CURRENT_LEVEL';
  Self.SOFTWARE_INFORMATION := 'SOFTWARE_INFORMATION';
end;
class procedure TGameInfoData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameInfoData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameInfoData.abRead_instance: TGameInfoData;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TGameInfoData.getInstance: TGameInfoData;
begin
        Exit(TGameInfoData.instance);
end;
    

constructor TGameInfoData.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTGameInfoData: TObject;
begin
  Result := TGameInfoData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameInfoData, 'org.allbinary.game.GameInfoData', @abConstructTGameInfoData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameInfoData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.GameInfoData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

