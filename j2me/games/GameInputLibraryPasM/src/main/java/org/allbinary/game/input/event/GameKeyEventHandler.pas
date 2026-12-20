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
// package org.allbinary.game.input.event
unit GameKeyEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, EventListenerInterface, CommonStrings, PressGameKeyEventHandler, UpGameKeyEventHandler, DownGameKeyEventHandler;

type
  {AB:TYPES}
  TGameKeyEventHandler = class(TObject)
  public
    logUtil: TLogUtil;
    commonStrings: TCommonStrings;
    pressGameKeyEventHandler: TPressGameKeyEventHandler;
    upGameKeyEventHandler: TUpGameKeyEventHandler;
    downGameKeyEventHandler: TDownGameKeyEventHandler;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameKeyEventHandler;
    class function abRead_instance: TGameKeyEventHandler; static;
    class property instance: TGameKeyEventHandler read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameKeyEventHandler; static;
        procedure removeAllListeners; virtual;
        procedure addListenerForPlayer(eventListenerInterface_: IEventListenerInterface; playerInputId: Integer); virtual;
        procedure addListener(eventListenerInterface_: IEventListenerInterface); virtual;
        procedure removeListener(eventListenerInterface_: IEventListenerInterface); virtual;
  end;

implementation

{AB:CODE}

procedure TGameKeyEventHandler.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonStrings := TCommonStrings.getInstance();
  Self.pressGameKeyEventHandler := TPressGameKeyEventHandler.getInstance();
  Self.upGameKeyEventHandler := TUpGameKeyEventHandler.getInstance();
  Self.downGameKeyEventHandler := TDownGameKeyEventHandler.getInstance();
end;
class procedure TGameKeyEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameKeyEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameKeyEventHandler.abRead_instance: TGameKeyEventHandler;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameKeyEventHandler.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameKeyEventHandler.getInstance: TGameKeyEventHandler;
begin
        Exit(TGameKeyEventHandler.instance);
end;
    

procedure TGameKeyEventHandler.removeAllListeners;
begin
    TJava.MonitorEnter(Self);
    try
        Self.pressGameKeyEventHandler.removeAllListeners();
        Self.upGameKeyEventHandler.removeAllListeners();
        Self.downGameKeyEventHandler.removeAllListeners();
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

procedure TGameKeyEventHandler.addListenerForPlayer(eventListenerInterface_: IEventListenerInterface; playerInputId: Integer);
begin
        Self.logUtil.putF(TJava.ToString(TJava.ToObject(eventListenerInterface_)), TJava.Box(Self), Self.commonStrings.ADD_LISTENER);
        Self.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface_);
        Self.upGameKeyEventHandler.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface_);
        Self.downGameKeyEventHandler.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface_);
end;
    

procedure TGameKeyEventHandler.addListener(eventListenerInterface_: IEventListenerInterface);
begin
        Self.logUtil.putF(TJava.ToString(TJava.ToObject(eventListenerInterface_)), TJava.Box(Self), Self.commonStrings.ADD_LISTENER);
        Self.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface_);
        Self.upGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface_);
        Self.downGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface_);
end;
    

procedure TGameKeyEventHandler.removeListener(eventListenerInterface_: IEventListenerInterface);
begin
        Self.logUtil.putF(TJava.ToString(TJava.ToObject(eventListenerInterface_)), TJava.Box(Self), Self.commonStrings.REMOVE_LISTENER);
        Self.pressGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface_);
        Self.upGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface_);
        Self.downGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface_);
end;

function abConstructTGameKeyEventHandler: TObject;
begin
  Result := TGameKeyEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameKeyEventHandler, 'org.allbinary.game.input.event.GameKeyEventHandler', @abConstructTGameKeyEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameKeyEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.event.GameKeyEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

