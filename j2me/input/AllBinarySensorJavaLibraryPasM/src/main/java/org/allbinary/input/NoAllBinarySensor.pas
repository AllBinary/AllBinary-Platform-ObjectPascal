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
// package org.allbinary.input
unit NoAllBinarySensor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinarySensor;

type
  {AB:TYPES}
  TNoAllBinarySensor = class(TAllBinarySensor)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNoAllBinarySensor;
    class function abRead_instance: TNoAllBinarySensor; static;
    class property instance: TNoAllBinarySensor read abRead_instance;
        class function getInstance: TNoAllBinarySensor; static;
        constructor Create;
  end;

implementation

{AB:CODE}
class procedure TNoAllBinarySensor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNoAllBinarySensor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoAllBinarySensor.abRead_instance: TNoAllBinarySensor;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TNoAllBinarySensor.getInstance: TNoAllBinarySensor;
begin
        Exit(TNoAllBinarySensor.instance);
end;
    

constructor TNoAllBinarySensor.Create;
begin
    inherited Create;
end;

function abConstructTNoAllBinarySensor: TObject;
begin
  Result := TNoAllBinarySensor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoAllBinarySensor, 'org.allbinary.input.NoAllBinarySensor', @abConstructTNoAllBinarySensor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoAllBinarySensor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.NoAllBinarySensor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

