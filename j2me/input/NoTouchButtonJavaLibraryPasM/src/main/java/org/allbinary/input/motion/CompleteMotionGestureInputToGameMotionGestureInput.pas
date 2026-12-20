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
// package org.allbinary.input.motion
unit CompleteMotionGestureInputToGameMotionGestureInput;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CommonStrings;

type
  {AB:TYPES}
  TCompleteMotionGestureInputToGameMotionGestureInput = class(TObject)
  public
    commonStrings: TCommonStrings;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCompleteMotionGestureInputToGameMotionGestureInput;
    class function abRead_instance: TCompleteMotionGestureInputToGameMotionGestureInput; static;
    class property instance: TCompleteMotionGestureInputToGameMotionGestureInput read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCompleteMotionGestureInputToGameMotionGestureInput; static;
        procedure init; virtual;
  end;

implementation
uses
  PreLogUtil;


{AB:CODE}

procedure TCompleteMotionGestureInputToGameMotionGestureInput.InitFields;
begin
  Self.commonStrings := TCommonStrings.getInstance();
end;
class procedure TCompleteMotionGestureInputToGameMotionGestureInput.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCompleteMotionGestureInputToGameMotionGestureInput.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCompleteMotionGestureInputToGameMotionGestureInput.abRead_instance: TCompleteMotionGestureInputToGameMotionGestureInput;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCompleteMotionGestureInputToGameMotionGestureInput.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCompleteMotionGestureInputToGameMotionGestureInput.getInstance: TCompleteMotionGestureInputToGameMotionGestureInput;
begin
        Exit(TCompleteMotionGestureInputToGameMotionGestureInput.instance);
end;
    

procedure TCompleteMotionGestureInputToGameMotionGestureInput.init;
begin
        TPreLogUtil.put('No Touch Button = No Compound Motion Gestures', TJava.Box(Self), Self.commonStrings.INIT);
end;

function abConstructTCompleteMotionGestureInputToGameMotionGestureInput: TObject;
begin
  Result := TCompleteMotionGestureInputToGameMotionGestureInput.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCompleteMotionGestureInputToGameMotionGestureInput, 'org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput', @abConstructTCompleteMotionGestureInputToGameMotionGestureInput);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCompleteMotionGestureInputToGameMotionGestureInput.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

