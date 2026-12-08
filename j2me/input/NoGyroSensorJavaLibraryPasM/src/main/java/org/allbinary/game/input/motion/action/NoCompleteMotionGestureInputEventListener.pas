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
// package org.allbinary.game.input.motion.action
unit NoCompleteMotionGestureInputEventListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CompleteMotionGestureInputEvent, CompleteMotionGestureInputEventListenerInterface, AllBinaryEventObject, EventListenerInterface;

type
  {AB:TYPES}
  TNoCompleteMotionGestureInputEventListener = class(TInterfacedObject, ICompleteMotionGestureInputEventListenerInterface, IEventListenerInterface)
  public
    class var instance: TNoCompleteMotionGestureInputEventListener;
    function JavaObject: TObject;
        constructor Create;
        procedure onEvent(eventObject: TAllBinaryEventObject); virtual;
        procedure onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_: TCompleteMotionGestureInputEvent); virtual;
        class function getInstance: TNoCompleteMotionGestureInputEventListener; static;
  end;

implementation
uses
  ForcedLogUtil, EventStrings;


{AB:CODE}

function TNoCompleteMotionGestureInputEventListener.JavaObject: TObject;
begin
  Result := Self;
end;
    

constructor TNoCompleteMotionGestureInputEventListener.Create;
begin
    inherited Create;
end;
    

procedure TNoCompleteMotionGestureInputEventListener.onEvent(eventObject: TAllBinaryEventObject);
begin
        TForcedLogUtil.log(TEventStrings.getInstance().PERFORMANCE_MESSAGE, TJava.Box(Self));
end;
    

procedure TNoCompleteMotionGestureInputEventListener.onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_: TCompleteMotionGestureInputEvent);
begin
end;
    

class function TNoCompleteMotionGestureInputEventListener.getInstance: TNoCompleteMotionGestureInputEventListener;
begin
        Exit(TNoCompleteMotionGestureInputEventListener.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TNoCompleteMotionGestureInputEventListener.instance := TNoCompleteMotionGestureInputEventListener.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

