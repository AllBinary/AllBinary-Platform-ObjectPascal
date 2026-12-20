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
// package org.allbinary.game.midlet
unit DemoGameMidletStateFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DemoGameMidletState;

type
  {AB:TYPES}
  TDemoGameMidletStateFactory = class(TObject)
  public
    NONE: TDemoGameMidletState;
    START_DEMO: TDemoGameMidletState;
    START_GAME: TDemoGameMidletState;
    START_INPUT_MAPPING: TDemoGameMidletState;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_STATE: TDemoGameMidletStateFactory;
    class function abRead_STATE: TDemoGameMidletStateFactory; static;
    class property STATE: TDemoGameMidletStateFactory read abRead_STATE write abValue_STATE;
    procedure InitFields;
        constructor Create;
        class function getInstance: TDemoGameMidletStateFactory; static;
  end;

implementation

{AB:CODE}

procedure TDemoGameMidletStateFactory.InitFields;
begin
  Self.NONE := TDemoGameMidletState.Create();
  Self.START_DEMO := TDemoGameMidletState.Create();
  Self.START_GAME := TDemoGameMidletState.Create();
  Self.START_INPUT_MAPPING := TDemoGameMidletState.Create();
end;
class procedure TDemoGameMidletStateFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_STATE := TDemoGameMidletStateFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDemoGameMidletStateFactory.abRead_STATE: TDemoGameMidletStateFactory;
begin
  abInitStatics();
  Result := abValue_STATE;
end;

    

constructor TDemoGameMidletStateFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TDemoGameMidletStateFactory.getInstance: TDemoGameMidletStateFactory;
begin
        Exit(TDemoGameMidletStateFactory.STATE);
end;

function abConstructTDemoGameMidletStateFactory: TObject;
begin
  Result := TDemoGameMidletStateFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDemoGameMidletStateFactory, 'org.allbinary.game.midlet.DemoGameMidletStateFactory', @abConstructTDemoGameMidletStateFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDemoGameMidletStateFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.midlet.DemoGameMidletStateFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

