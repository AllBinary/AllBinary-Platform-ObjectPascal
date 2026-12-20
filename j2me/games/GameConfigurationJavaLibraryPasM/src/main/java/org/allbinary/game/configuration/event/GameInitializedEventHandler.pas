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
// package org.allbinary.game.configuration.event
unit GameInitializedEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TGameInitializedEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_gameKeyEventHandler: TGameInitializedEventHandler;
    class function abRead_gameKeyEventHandler: TGameInitializedEventHandler; static;
    class property gameKeyEventHandler: TGameInitializedEventHandler read abRead_gameKeyEventHandler;
        constructor Create;
        class function getInstance: TGameInitializedEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  GameInitializedListenerInterface, GameInitializedEvent;


{AB:CODE}
class procedure TGameInitializedEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_gameKeyEventHandler := TGameInitializedEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameInitializedEventHandler.abRead_gameKeyEventHandler: TGameInitializedEventHandler;
begin
  abInitStatics();
  Result := abValue_gameKeyEventHandler;
end;

    

constructor TGameInitializedEventHandler.Create;
begin
    inherited Create;
end;
    

class function TGameInitializedEventHandler.getInstance: TGameInitializedEventHandler;
begin
        Exit(TGameInitializedEventHandler.gameKeyEventHandler);
end;
    

// throws Exception
procedure TGameInitializedEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  gameInitializedListenerInterface_: IGameInitializedListenerInterface;
begin
        gameInitializedListenerInterface_ := ((TJava.ToObject(eventListenerInterface_) as IGameInitializedListenerInterface));
        gameInitializedListenerInterface_.onGameInitialized(TGameInitializedEvent(TJava.ToObject(eventObject)));
end;

function abConstructTGameInitializedEventHandler: TObject;
begin
  Result := TGameInitializedEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameInitializedEventHandler, 'org.allbinary.game.configuration.event.GameInitializedEventHandler', @abConstructTGameInitializedEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameInitializedEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.event.GameInitializedEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

