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
unit GameKeyCompleteMotionGestureInputEventFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, BasicArrayList, GameKeyCompleteMotionGestureInputEvent;

type
  {AB:TYPES}
  TGameKeyCompleteMotionGestureInputEventFactory = class(TObject)
  public
    logUtil: TLogUtil;
    eventList: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TGameKeyCompleteMotionGestureInputEventFactory;
    class function abRead_SINGLETON: TGameKeyCompleteMotionGestureInputEventFactory; static;
    class property SINGLETON: TGameKeyCompleteMotionGestureInputEventFactory read abRead_SINGLETON;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameKeyCompleteMotionGestureInputEventFactory; static;
        procedure add(gameKeyCompleteMotionGestureInputEvent_: TGameKeyCompleteMotionGestureInputEvent); virtual;
        procedure updateAll; virtual;
  end;

implementation
uses
  StringMaker, CommonLabels, BasicArrayListD;


{AB:CODE}

procedure TGameKeyCompleteMotionGestureInputEventFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.eventList := TBasicArrayListD.Create();
end;
class procedure TGameKeyCompleteMotionGestureInputEventFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TGameKeyCompleteMotionGestureInputEventFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameKeyCompleteMotionGestureInputEventFactory.abRead_SINGLETON: TGameKeyCompleteMotionGestureInputEventFactory;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TGameKeyCompleteMotionGestureInputEventFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameKeyCompleteMotionGestureInputEventFactory.getInstance: TGameKeyCompleteMotionGestureInputEventFactory;
begin
        Exit(TGameKeyCompleteMotionGestureInputEventFactory.SINGLETON);
end;
    

procedure TGameKeyCompleteMotionGestureInputEventFactory.add(gameKeyCompleteMotionGestureInputEvent_: TGameKeyCompleteMotionGestureInputEvent);
begin
        Self.eventList.add(TJava.Box(gameKeyCompleteMotionGestureInputEvent_));
end;
    

procedure TGameKeyCompleteMotionGestureInputEventFactory.updateAll;
var
  gameKeyCompleteMotionGestureInputEvent_: TGameKeyCompleteMotionGestureInputEvent;
  index: Integer;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(TCommonLabels.getInstance().START_LABEL).appendint(Self.eventList.size()).toString(), TJava.Box(Self), 'updateAll');
        for index := (Self.eventList.size()) - (1) downto 0 do begin
            gameKeyCompleteMotionGestureInputEvent_ := TGameKeyCompleteMotionGestureInputEvent(TJava.ToObject(Self.eventList.objectArray[index]));
            gameKeyCompleteMotionGestureInputEvent_.update();
        end;
    finally
        abT1.Free;
    end;
end;

function abConstructTGameKeyCompleteMotionGestureInputEventFactory: TObject;
begin
  Result := TGameKeyCompleteMotionGestureInputEventFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameKeyCompleteMotionGestureInputEventFactory, 'org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory', @abConstructTGameKeyCompleteMotionGestureInputEventFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameKeyCompleteMotionGestureInputEventFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

