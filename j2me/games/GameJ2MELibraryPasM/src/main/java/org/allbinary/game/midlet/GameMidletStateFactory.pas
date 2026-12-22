// Generated Code Do Not Modify
// package org.allbinary.game.midlet
unit GameMidletStateFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameState, LogUtil;

type
  {AB:TYPES}
  TGameMidletStateFactory = class(TObject)
  public
    logUtil: TLogUtil;
    currentGameState: TGameState;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_INSTANCE: TGameMidletStateFactory;
    class function abRead_INSTANCE: TGameMidletStateFactory; static;
    class property INSTANCE: TGameMidletStateFactory read abRead_INSTANCE;
    procedure InitFields;
        constructor Create;
        class function getInstance: TGameMidletStateFactory; static;
        function getCurrentGameState: TGameState; virtual;
        procedure setCurrentGameState(currentGameState: TGameState); virtual;
  end;

implementation
uses
  GameStateFactory, StringMaker, StringUtil, CommonLabels;


{AB:CODE}

procedure TGameMidletStateFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.currentGameState := TGameStateFactory.getInstance().NO_GAME_STATE;
end;
class procedure TGameMidletStateFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_INSTANCE := TGameMidletStateFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameMidletStateFactory.abRead_INSTANCE: TGameMidletStateFactory;
begin
  abInitStatics();
  Result := abValue_INSTANCE;
end;

    

constructor TGameMidletStateFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TGameMidletStateFactory.getInstance: TGameMidletStateFactory;
begin
        Exit(TGameMidletStateFactory.INSTANCE);
end;
    

function TGameMidletStateFactory.getCurrentGameState: TGameState;
begin
        Exit(Self.currentGameState);
end;
    

procedure TGameMidletStateFactory.setCurrentGameState(currentGameState: TGameState);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(TCommonLabels.getInstance().CURRENT).append(' GameState: ').append(TStringUtil.getInstance().toString(currentGameState)).toString(), TJava.Box(Self), 'setCurrentGameState');
        Self.currentGameState := currentGameState;
    finally
        abT1.Free;
    end;
end;

function abConstructTGameMidletStateFactory: TObject;
begin
  Result := TGameMidletStateFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameMidletStateFactory, 'org.allbinary.game.midlet.GameMidletStateFactory', @abConstructTGameMidletStateFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameMidletStateFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.midlet.GameMidletStateFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

