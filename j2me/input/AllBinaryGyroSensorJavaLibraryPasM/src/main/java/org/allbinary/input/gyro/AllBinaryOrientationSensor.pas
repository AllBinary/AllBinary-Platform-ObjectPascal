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
// package org.allbinary.input.gyro
unit AllBinaryOrientationSensor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CompleteMotionGestureInputEventListenerInterface, AllBinarySensor, Orientation;

type
  {AB:TYPES}
  TAllBinaryOrientationSensor = class(TAllBinarySensor)
  public
    sensorDataFloatArray: TArray<Single>;
    listener: ICompleteMotionGestureInputEventListenerInterface;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_ALLBINARY_ORIENTATION_SENSOR: TAllBinaryOrientationSensor;
    class function abRead_NULL_ALLBINARY_ORIENTATION_SENSOR: TAllBinaryOrientationSensor; static;
    class property NULL_ALLBINARY_ORIENTATION_SENSOR: TAllBinaryOrientationSensor read abRead_NULL_ALLBINARY_ORIENTATION_SENSOR;
    procedure InitFields;
        procedure setCompleteMotionGestureInputEventListener(completeMotionGestureInputEventListenerInterface_: ICompleteMotionGestureInputEventListenerInterface); virtual;
        constructor Create;
        function getOrientation: TOrientation; virtual;
  end;

implementation
uses
  NoCompleteMotionGestureInputEventListener, PrimitiveFloatUtil;


{AB:CODE}

procedure TAllBinaryOrientationSensor.InitFields;
begin
  Self.sensorDataFloatArray := TPrimitiveFloatUtil.getArrayInstance();
  Self.listener := TNoCompleteMotionGestureInputEventListener.getInstance();
end;
class procedure TAllBinaryOrientationSensor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_ALLBINARY_ORIENTATION_SENSOR := TAllBinaryOrientationSensor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAllBinaryOrientationSensor.abRead_NULL_ALLBINARY_ORIENTATION_SENSOR: TAllBinaryOrientationSensor;
begin
  abInitStatics();
  Result := abValue_NULL_ALLBINARY_ORIENTATION_SENSOR;
end;

    

procedure TAllBinaryOrientationSensor.setCompleteMotionGestureInputEventListener(completeMotionGestureInputEventListenerInterface_: ICompleteMotionGestureInputEventListenerInterface);
begin
        Self.listener := completeMotionGestureInputEventListenerInterface_;
end;
    

constructor TAllBinaryOrientationSensor.Create;
begin
    inherited Create;
    InitFields;
end;
    

// throws Exception
function TAllBinaryOrientationSensor.getOrientation: TOrientation;
begin
        raise SysUtils.Exception.Create(Self.commonStrings.NOT_IMPLEMENTED);
end;

function abConstructTAllBinaryOrientationSensor: TObject;
begin
  Result := TAllBinaryOrientationSensor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAllBinaryOrientationSensor, 'org.allbinary.input.gyro.AllBinaryOrientationSensor', @abConstructTAllBinaryOrientationSensor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAllBinaryOrientationSensor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.gyro.AllBinaryOrientationSensor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

