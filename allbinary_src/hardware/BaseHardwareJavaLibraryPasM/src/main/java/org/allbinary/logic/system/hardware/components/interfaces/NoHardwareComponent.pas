{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
unit NoHardwareComponent;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, HardwareComponentInterface;

type
  {AB:TYPES}
  TNoHardwareComponent = class(TInterfacedObject, IHardwareComponentInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNoHardwareComponent;
    class function abRead_instance: TNoHardwareComponent; static;
    class property instance: TNoHardwareComponent read abRead_instance;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TNoHardwareComponent; static;
        function compareTo(componentInterface: IHardwareComponentInterface): Boolean; virtual;
        function toString: string; override;
  end;

implementation
uses
  StringUtil;


{AB:CODE}
class procedure TNoHardwareComponent.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNoHardwareComponent.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoHardwareComponent.abRead_instance: TNoHardwareComponent;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TNoHardwareComponent.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNoHardwareComponent.Create;
begin
  inherited Create;
end;
    

class function TNoHardwareComponent.getInstance: TNoHardwareComponent;
begin
        Exit(TNoHardwareComponent.instance);
end;
    

function TNoHardwareComponent.compareTo(componentInterface: IHardwareComponentInterface): Boolean;
begin
        if TJava.ToObject(Self) = TJava.ToObject(componentInterface) then begin
            Exit(True);
        end;
        Exit(False);
end;
    

function TNoHardwareComponent.toString: string;
begin
        Exit(TStringUtil.getInstance().NULL_STRING);
end;

function abConstructTNoHardwareComponent: TObject;
begin
  Result := TNoHardwareComponent.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoHardwareComponent, 'org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent', @abConstructTNoHardwareComponent);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoHardwareComponent.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

