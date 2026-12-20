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
// package org.allbinary.game.displayable.canvas
unit NoMenuInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyEvent, MotionGestureEvent, BasicMenuInputProcessor;

type
  {AB:TYPES}
  TNoMenuInputProcessor = class(TBasicMenuInputProcessor)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNoMenuInputProcessor;
    class function abRead_SINGLETON: TNoMenuInputProcessor; static;
    class property SINGLETON: TNoMenuInputProcessor read abRead_SINGLETON;
        class function getInstance: TNoMenuInputProcessor; static;
        constructor Create;
        procedure onDownGameKeyEvent(gameKeyEvent_: TGameKeyEvent); override;
        procedure onUpGameKeyEvent(gameKeyEvent_: TGameKeyEvent); override;
        procedure onMotionGestureEvent(motionGestureEvent_: TMotionGestureEvent); override;
  end;

implementation
uses
  NullCanvas, BasicArrayListUtil;


{AB:CODE}
class procedure TNoMenuInputProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNoMenuInputProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoMenuInputProcessor.abRead_SINGLETON: TNoMenuInputProcessor;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TNoMenuInputProcessor.getInstance: TNoMenuInputProcessor;
begin
        Exit(TNoMenuInputProcessor.SINGLETON);
end;
    

constructor TNoMenuInputProcessor.Create;
begin
        inherited Create(TBasicArrayListUtil.getInstance().getImmutableInstance(), -1, TNullCanvas.NULL_CANVAS);
end;
    

procedure TNoMenuInputProcessor.onDownGameKeyEvent(gameKeyEvent_: TGameKeyEvent);
begin
    TJava.MonitorEnter(Self);
    try
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

procedure TNoMenuInputProcessor.onUpGameKeyEvent(gameKeyEvent_: TGameKeyEvent);
begin
    TJava.MonitorEnter(Self);
    try
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

procedure TNoMenuInputProcessor.onMotionGestureEvent(motionGestureEvent_: TMotionGestureEvent);
begin
end;

function abConstructTNoMenuInputProcessor: TObject;
begin
  Result := TNoMenuInputProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoMenuInputProcessor, 'org.allbinary.game.displayable.canvas.NoMenuInputProcessor', @abConstructTNoMenuInputProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoMenuInputProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.NoMenuInputProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

