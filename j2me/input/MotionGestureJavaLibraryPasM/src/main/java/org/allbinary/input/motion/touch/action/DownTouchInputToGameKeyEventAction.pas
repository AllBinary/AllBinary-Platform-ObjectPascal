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
// package org.allbinary.input.motion.touch.action
unit DownTouchInputToGameKeyEventAction;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyCompleteMotionGestureInputEvent;

type
  {AB:TYPES}
  TDownTouchInputToGameKeyEventAction = class(TGameKeyCompleteMotionGestureInputEvent)
  public
    class var instance: TObject;
        class function getInstance: TGameKeyCompleteMotionGestureInputEvent; static;
        constructor Create;
  end;

implementation
uses
  PlatformInputMappingFactory, TouchMotionGestureFactory, NullUtil;


{AB:CODE}
    

class function TDownTouchInputToGameKeyEventAction.getInstance: TGameKeyCompleteMotionGestureInputEvent;
begin
        if (TDownTouchInputToGameKeyEventAction.instance) = (TNullUtil.getInstance().NULL_OBJECT) then begin
            TDownTouchInputToGameKeyEventAction.instance := TDownTouchInputToGameKeyEventAction.Create();
        end;
        Exit(TGameKeyCompleteMotionGestureInputEvent(TJava.ToObject(TDownTouchInputToGameKeyEventAction.instance)));
end;
    

constructor TDownTouchInputToGameKeyEventAction.Create;
begin
        inherited Create('Down Action', TTouchMotionGestureFactory.getInstance().DOWN, TPlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping());
end;

function abConstructTDownTouchInputToGameKeyEventAction: TObject;
begin
  Result := TDownTouchInputToGameKeyEventAction.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDownTouchInputToGameKeyEventAction, 'org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction', @abConstructTDownTouchInputToGameKeyEventAction);
  try
  TDownTouchInputToGameKeyEventAction.instance := TJava.Box(TNullUtil.getInstance().NULL_OBJECT);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

