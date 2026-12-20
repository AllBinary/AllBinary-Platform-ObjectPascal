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
unit ScrolledMotionGesturesHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TScrolledMotionGesturesHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TScrolledMotionGesturesHandler;
    class function abRead_SINGLETON: TScrolledMotionGesturesHandler; static;
    class property SINGLETON: TScrolledMotionGesturesHandler read abRead_SINGLETON;
        class function getInstance: TScrolledMotionGesturesHandler; static;
        constructor Create;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  BaseMotionGestureEventListener, MotionGestureEvent;


{AB:CODE}
class procedure TScrolledMotionGesturesHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TScrolledMotionGesturesHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TScrolledMotionGesturesHandler.abRead_SINGLETON: TScrolledMotionGesturesHandler;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TScrolledMotionGesturesHandler.getInstance: TScrolledMotionGesturesHandler;
begin
        Exit(TScrolledMotionGesturesHandler.SINGLETON);
end;
    

constructor TScrolledMotionGesturesHandler.Create;
begin
    inherited Create;
end;
    

// throws Exception
procedure TScrolledMotionGesturesHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  baseMotionGestureEventListener_: IBaseMotionGestureEventListener;
begin
        baseMotionGestureEventListener_ := (TJava.ToObject(eventListenerInterface_) as IBaseMotionGestureEventListener);
        baseMotionGestureEventListener_.onScrolledMotionGestureEvent(TMotionGestureEvent(TJava.ToObject(eventObject)));
end;

function abConstructTScrolledMotionGesturesHandler: TObject;
begin
  Result := TScrolledMotionGesturesHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScrolledMotionGesturesHandler, 'org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler', @abConstructTScrolledMotionGesturesHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TScrolledMotionGesturesHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

