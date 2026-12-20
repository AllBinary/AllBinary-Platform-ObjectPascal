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
// package org.allbinary.input.motion.trackball.action
unit DownTrackballInputToGameKeyEventAction;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyCompleteMotionGestureInputEvent;

type
  {AB:TYPES}
  TDownTrackballInputToGameKeyEventAction = class(TGameKeyCompleteMotionGestureInputEvent)
  public
    class var instance: TObject;
        class function getInstance: TGameKeyCompleteMotionGestureInputEvent; static;
        constructor Create;
  end;

implementation
uses
  PlatformInputMappingFactory, TrackballMotionGestureFactory, NullUtil;


{AB:CODE}
    

class function TDownTrackballInputToGameKeyEventAction.getInstance: TGameKeyCompleteMotionGestureInputEvent;
begin
        if (TDownTrackballInputToGameKeyEventAction.instance) = (TNullUtil.getInstance().NULL_OBJECT) then begin
            TDownTrackballInputToGameKeyEventAction.instance := TDownTrackballInputToGameKeyEventAction.Create();
        end;
        Exit(TGameKeyCompleteMotionGestureInputEvent(TJava.ToObject(TDownTrackballInputToGameKeyEventAction.instance)));
end;
    

constructor TDownTrackballInputToGameKeyEventAction.Create;
begin
        inherited Create('Down Action', TTrackballMotionGestureFactory.getInstance().DOWN, TPlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping());
end;

function abConstructTDownTrackballInputToGameKeyEventAction: TObject;
begin
  Result := TDownTrackballInputToGameKeyEventAction.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDownTrackballInputToGameKeyEventAction, 'org.allbinary.input.motion.trackball.action.DownTrackballInputToGameKeyEventAction', @abConstructTDownTrackballInputToGameKeyEventAction);
  try
  TDownTrackballInputToGameKeyEventAction.instance := TJava.Box(TNullUtil.getInstance().NULL_OBJECT);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.trackball.action.DownTrackballInputToGameKeyEventAction', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

