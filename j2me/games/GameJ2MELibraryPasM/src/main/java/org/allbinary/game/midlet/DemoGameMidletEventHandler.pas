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
unit DemoGameMidletEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TDemoGameMidletEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_gameKeyEventHandler: TDemoGameMidletEventHandler;
    class function abRead_gameKeyEventHandler: TDemoGameMidletEventHandler; static;
    class property gameKeyEventHandler: TDemoGameMidletEventHandler read abRead_gameKeyEventHandler;
        constructor Create;
        class function getInstance: TDemoGameMidletEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  DemoGameMidletEventListener, DemoGameMidletEvent;


{AB:CODE}
class procedure TDemoGameMidletEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_gameKeyEventHandler := TDemoGameMidletEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDemoGameMidletEventHandler.abRead_gameKeyEventHandler: TDemoGameMidletEventHandler;
begin
  abInitStatics();
  Result := abValue_gameKeyEventHandler;
end;

    

constructor TDemoGameMidletEventHandler.Create;
begin
    inherited Create;
end;
    

class function TDemoGameMidletEventHandler.getInstance: TDemoGameMidletEventHandler;
begin
        Exit(TDemoGameMidletEventHandler.gameKeyEventHandler);
end;
    

// throws Exception
procedure TDemoGameMidletEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  demoGameMidletEventListener_: IDemoGameMidletEventListener;
begin
        demoGameMidletEventListener_ := (TJava.ToObject(eventListenerInterface_) as IDemoGameMidletEventListener);
        demoGameMidletEventListener_.onDemoGameMidletEvent(TDemoGameMidletEvent(TJava.ToObject(eventObject)));
end;

function abConstructTDemoGameMidletEventHandler: TObject;
begin
  Result := TDemoGameMidletEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDemoGameMidletEventHandler, 'org.allbinary.game.midlet.DemoGameMidletEventHandler', @abConstructTDemoGameMidletEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDemoGameMidletEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.midlet.DemoGameMidletEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

