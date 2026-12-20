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
// package org.allbinary.input.motion.gesture.observer
unit MovedMotionGesturesHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TMovedMotionGesturesHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TMovedMotionGesturesHandler;
    class function abRead_SINGLETON: TMovedMotionGesturesHandler; static;
    class property SINGLETON: TMovedMotionGesturesHandler read abRead_SINGLETON;
        class function getInstance: TMovedMotionGesturesHandler; static;
        constructor Create;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  BaseMotionGestureEventListener, MotionGestureEvent;


{AB:CODE}
class procedure TMovedMotionGesturesHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TMovedMotionGesturesHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMovedMotionGesturesHandler.abRead_SINGLETON: TMovedMotionGesturesHandler;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TMovedMotionGesturesHandler.getInstance: TMovedMotionGesturesHandler;
begin
        Exit(TMovedMotionGesturesHandler.SINGLETON);
end;
    

constructor TMovedMotionGesturesHandler.Create;
begin
    inherited Create;
end;
    

// throws Exception
procedure TMovedMotionGesturesHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  baseMotionGestureEventListener_: IBaseMotionGestureEventListener;
begin
        baseMotionGestureEventListener_ := (TJava.ToObject(eventListenerInterface_) as IBaseMotionGestureEventListener);
        baseMotionGestureEventListener_.onMotionGestureEvent(TMotionGestureEvent(TJava.ToObject(eventObject)));
end;

function abConstructTMovedMotionGesturesHandler: TObject;
begin
  Result := TMovedMotionGesturesHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMovedMotionGesturesHandler, 'org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler', @abConstructTMovedMotionGesturesHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMovedMotionGesturesHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

