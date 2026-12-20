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
// package org.allbinary.logic.system.hardware.components
unit ComponentFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Component;

type
  {AB:TYPES}
  TComponentFactory = class(TObject)
  public
    VGA: TComponent;
    IDE: TComponent;
    SCSI: TComponent;
    BRIDGE: TComponent;
    ETHERNET: TComponent;
    USB: TComponent;
    MULTIMEDIA: TComponent;
    PCI: TComponent;
    RAID: TComponent;
    SMBUS: TComponent;
    PIC: TComponent;
    Class_: TComponent;
    UNKNOWN: TComponent;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TComponentFactory;
    class function abRead_instance: TComponentFactory; static;
    class property instance: TComponentFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TComponentFactory; static;
  end;

implementation
uses
  CommonStrings;


{AB:CODE}

procedure TComponentFactory.InitFields;
begin
  Self.VGA := TComponent.Create('VGA');
  Self.IDE := TComponent.Create('IDE');
  Self.SCSI := TComponent.Create('SCSI');
  Self.BRIDGE := TComponent.Create('bridge');
  Self.ETHERNET := TComponent.Create('Ethernet');
  Self.USB := TComponent.Create('USB');
  Self.MULTIMEDIA := TComponent.Create('Multimedia');
  Self.PCI := TComponent.Create('PCI');
  Self.RAID := TComponent.Create('RAID');
  Self.SMBUS := TComponent.Create('SMBus');
  Self.PIC := TComponent.Create('PIC');
  Self.Class_ := TComponent.Create('Class');
  Self.UNKNOWN := TComponent.Create(TCommonStrings.getInstance().UNKNOWN);
end;
class procedure TComponentFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TComponentFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TComponentFactory.abRead_instance: TComponentFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TComponentFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TComponentFactory.getInstance: TComponentFactory;
begin
        Exit(TComponentFactory.instance);
end;

function abConstructTComponentFactory: TObject;
begin
  Result := TComponentFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TComponentFactory, 'org.allbinary.logic.system.hardware.components.ComponentFactory', @abConstructTComponentFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TComponentFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.hardware.components.ComponentFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

