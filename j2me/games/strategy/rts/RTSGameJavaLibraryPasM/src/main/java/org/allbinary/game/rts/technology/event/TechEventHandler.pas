{
 
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
}
// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology.event
unit TechEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TTechEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_eventHandler: TTechEventHandler;
    class function abRead_eventHandler: TTechEventHandler; static;
    class property eventHandler: TTechEventHandler read abRead_eventHandler;
        constructor Create;
        class function getInstance: TTechEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  TechEventListenerInterface;


{AB:CODE}
class procedure TTechEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_eventHandler := TTechEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTechEventHandler.abRead_eventHandler: TTechEventHandler;
begin
  abInitStatics();
  Result := abValue_eventHandler;
end;

    

constructor TTechEventHandler.Create;
begin
    inherited Create;
end;
    

class function TTechEventHandler.getInstance: TTechEventHandler;
begin
        Exit(TTechEventHandler.eventHandler);
end;
    

// throws Exception
procedure TTechEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  techEventListenerInterface_: ITechEventListenerInterface;
begin
        techEventListenerInterface_ := ((TJava.ToObject(eventListenerInterface_) as ITechEventListenerInterface));
        techEventListenerInterface_.onTechEvent(eventObject);
end;

function abConstructTTechEventHandler: TObject;
begin
  Result := TTechEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTechEventHandler, 'org.allbinary.game.rts.technology.event.TechEventHandler', @abConstructTTechEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTechEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.rts.technology.event.TechEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

