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
unit GameStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGameStrings = class(TObject)
  public
    PROCESS_TICK: string;
    ON_GAME_INITIALIZED: string;
    UPDATESURFACE: string;
    ON_SET_DISPLAYABLE: string;
    UNPAUSE: string;
    TOGGLE_MENU: string;
    SET_GAME_OVER: string;
    GAME_STATE: string;
    SET_GAME_STATE: string;
    STOP_GAME_CANVAS_RUNNABLE_INTERFACE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameStrings;
    class function abRead_instance: TGameStrings; static;
    class property instance: TGameStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameStrings; static;
  end;

implementation

{AB:CODE}

procedure TGameStrings.InitFields;
begin
  Self.PROCESS_TICK := 'processTick';
  Self.ON_GAME_INITIALIZED := 'onGameInitialized';
  Self.UPDATESURFACE := 'updateSurface';
  Self.ON_SET_DISPLAYABLE := 'onSetDisplayable';
  Self.UNPAUSE := 'unPause';
  Self.TOGGLE_MENU := 'toggleMenu';
  Self.SET_GAME_OVER := 'setGameOver';
  Self.GAME_STATE := 'Game State: ';
  Self.SET_GAME_STATE := 'setGameState';
  Self.STOP_GAME_CANVAS_RUNNABLE_INTERFACE := 'stopGameCanvasRunnableInterface';
end;
class procedure TGameStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameStrings.abRead_instance: TGameStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameStrings.getInstance: TGameStrings;
begin
        Exit(TGameStrings.instance);
end;

function abConstructTGameStrings: TObject;
begin
  Result := TGameStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameStrings, 'org.allbinary.game.GameStrings', @abConstructTGameStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.GameStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

