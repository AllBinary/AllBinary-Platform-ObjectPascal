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
unit PlayerTypesFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PlayerType;

type
  {AB:TYPES}
  TPlayerTypesFactory = class(TObject)
  public
    PLAYER_TYPE_ONE: TPlayerType;
    PLAYER_TYPE_TWO: TPlayerType;
    PLAYER_TYPE_THREE: TPlayerType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TPlayerTypesFactory;
    class function abRead_SINGLETON: TPlayerTypesFactory; static;
    class property SINGLETON: TPlayerTypesFactory read abRead_SINGLETON;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPlayerTypesFactory; static;
  end;

implementation

{AB:CODE}

procedure TPlayerTypesFactory.InitFields;
begin
  Self.PLAYER_TYPE_ONE := TPlayerType.Create('Player Type One', 0);
  Self.PLAYER_TYPE_TWO := TPlayerType.Create('Player Type Two', 1);
  Self.PLAYER_TYPE_THREE := TPlayerType.Create('Player Type Three', 2);
end;
class procedure TPlayerTypesFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TPlayerTypesFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlayerTypesFactory.abRead_SINGLETON: TPlayerTypesFactory;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TPlayerTypesFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPlayerTypesFactory.getInstance: TPlayerTypesFactory;
begin
        Exit(TPlayerTypesFactory.SINGLETON);
end;

function abConstructTPlayerTypesFactory: TObject;
begin
  Result := TPlayerTypesFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlayerTypesFactory, 'org.allbinary.game.PlayerTypesFactory', @abConstructTPlayerTypesFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlayerTypesFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.PlayerTypesFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

