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
// package org.allbinary.game.tracking
unit TrackingEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TTrackingEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTrackingEventHandler;
    class function abRead_instance: TTrackingEventHandler; static;
    class property instance: TTrackingEventHandler read abRead_instance;
        class function getInstance: TTrackingEventHandler; static;
        constructor Create;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  TrackingEventListenerInterface, TrackingEvent;


{AB:CODE}
class procedure TTrackingEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTrackingEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTrackingEventHandler.abRead_instance: TTrackingEventHandler;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TTrackingEventHandler.getInstance: TTrackingEventHandler;
begin
        Exit(TTrackingEventHandler.instance);
end;
    

constructor TTrackingEventHandler.Create;
begin
    inherited Create;
end;
    

// throws Exception
procedure TTrackingEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  trackingEventListenerInterface_: ITrackingEventListenerInterface;
begin
        trackingEventListenerInterface_ := (TJava.ToObject(eventListenerInterface_) as ITrackingEventListenerInterface);
        trackingEventListenerInterface_.onMovement(TTrackingEvent(TJava.ToObject(eventObject)));
end;

function abConstructTTrackingEventHandler: TObject;
begin
  Result := TTrackingEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTrackingEventHandler, 'org.allbinary.game.tracking.TrackingEventHandler', @abConstructTTrackingEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTrackingEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.tracking.TrackingEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

