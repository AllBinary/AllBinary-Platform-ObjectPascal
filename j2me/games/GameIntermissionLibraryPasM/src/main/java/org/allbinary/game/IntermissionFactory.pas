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
unit IntermissionFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameState;

type
  {AB:TYPES}
  TIntermissionFactory = class(TObject)
  public
    START_LEVEL_INTERMISSION_GAME_STATE: TGameState;
    WAIT_LEVEL_INTERMISSION_GAME_STATE: TGameState;
    SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE: TGameState;
    SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE: TGameState;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TIntermissionFactory;
    class function abRead_instance: TIntermissionFactory; static;
    class property instance: TIntermissionFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TIntermissionFactory; static;
  end;

implementation
uses
  GameStateFactory;


{AB:CODE}

procedure TIntermissionFactory.InitFields;
begin
  Self.START_LEVEL_INTERMISSION_GAME_STATE := TGameStateFactory.getInstance().createGameState('START_LEVEL_INTERMISSION_GAME_STATE');
  Self.WAIT_LEVEL_INTERMISSION_GAME_STATE := TGameStateFactory.getInstance().createGameState('WAIT_LEVEL_INTERMISSION_GAME_STATE');
  Self.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE := TGameStateFactory.getInstance().createGameState('SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE');
  Self.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE := TGameStateFactory.getInstance().createGameState('SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE');
end;
class procedure TIntermissionFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TIntermissionFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TIntermissionFactory.abRead_instance: TIntermissionFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TIntermissionFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TIntermissionFactory.getInstance: TIntermissionFactory;
begin
        Exit(TIntermissionFactory.instance);
end;

function abConstructTIntermissionFactory: TObject;
begin
  Result := TIntermissionFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TIntermissionFactory, 'org.allbinary.game.IntermissionFactory', @abConstructTIntermissionFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TIntermissionFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.IntermissionFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

