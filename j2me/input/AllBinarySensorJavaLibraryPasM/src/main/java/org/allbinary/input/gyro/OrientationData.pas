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
unit OrientationData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOrientationData = class(TObject)
  public
    ORIENTATION_SENSOR_INPUT: string;
    ORIENTATION_TYPE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TOrientationData;
    class function abRead_SINGLETON: TOrientationData; static;
    class property SINGLETON: TOrientationData read abRead_SINGLETON;
    procedure InitFields;
        constructor Create;
        class function getInstance: TOrientationData; static;
  end;

implementation

{AB:CODE}

procedure TOrientationData.InitFields;
begin
  Self.ORIENTATION_SENSOR_INPUT := 'Orientation Sensor Input';
  Self.ORIENTATION_TYPE := 'Orientation Type';
end;
class procedure TOrientationData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TOrientationData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOrientationData.abRead_SINGLETON: TOrientationData;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TOrientationData.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TOrientationData.getInstance: TOrientationData;
begin
        Exit(TOrientationData.SINGLETON);
end;

function abConstructTOrientationData: TObject;
begin
  Result := TOrientationData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOrientationData, 'org.allbinary.input.gyro.OrientationData', @abConstructTOrientationData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOrientationData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.gyro.OrientationData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

