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
unit BasicHighScoresGameInfoFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameInfo;

type
  {AB:TYPES}
  TBasicHighScoresGameInfoFactory = class(TObject)
  public
    MULTI_PLAYER_SERVER: TGameInfo;
    SINGLE_PLAYER_SERVER: TGameInfo;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TBasicHighScoresGameInfoFactory;
    class function abRead_SINGLETON: TBasicHighScoresGameInfoFactory; static;
    class property SINGLETON: TBasicHighScoresGameInfoFactory read abRead_SINGLETON;
    procedure InitFields;
    constructor Create;
        class function getInstance: TBasicHighScoresGameInfoFactory; static;
  end;

implementation
uses
  GameTypeFactory, GameMode, PlayerTypesFactory;


{AB:CODE}

procedure TBasicHighScoresGameInfoFactory.InitFields;
begin
  Self.MULTI_PLAYER_SERVER := TGameInfo.Create(TGameTypeFactory.getInstance().MULTI_PLAYER, TGameMode.SERVER, TPlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0);
  Self.SINGLE_PLAYER_SERVER := TGameInfo.Create(TGameTypeFactory.getInstance().SINGLE_PLAYER, TGameMode.SERVER, TPlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0);
end;
class procedure TBasicHighScoresGameInfoFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TBasicHighScoresGameInfoFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicHighScoresGameInfoFactory.abRead_SINGLETON: TBasicHighScoresGameInfoFactory;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TBasicHighScoresGameInfoFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TBasicHighScoresGameInfoFactory.getInstance: TBasicHighScoresGameInfoFactory;
begin
        Exit(TBasicHighScoresGameInfoFactory.SINGLETON);
end;

function abConstructTBasicHighScoresGameInfoFactory: TObject;
begin
  Result := TBasicHighScoresGameInfoFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicHighScoresGameInfoFactory, 'org.allbinary.game.BasicHighScoresGameInfoFactory', @abConstructTBasicHighScoresGameInfoFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicHighScoresGameInfoFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.BasicHighScoresGameInfoFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

