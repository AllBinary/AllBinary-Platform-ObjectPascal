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
// package org.allbinary.game.layer.pickup
unit PickedUpLayerInterfaceFactoryBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Animation, AllBinaryLayer, PickedUpLayerType, PickedUpLayerInterfaceFactoryInterface;

type
  {AB:TYPES}
  TPickedUpLayerInterfaceFactoryBase = class(TInterfacedObject, IPickedUpLayerInterfaceFactoryInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PICKED_UP_LAYER_FACTORY_BASE: TPickedUpLayerInterfaceFactoryBase;
    class function abRead_NULL_PICKED_UP_LAYER_FACTORY_BASE: TPickedUpLayerInterfaceFactoryBase; static;
    class property NULL_PICKED_UP_LAYER_FACTORY_BASE: TPickedUpLayerInterfaceFactoryBase read abRead_NULL_PICKED_UP_LAYER_FACTORY_BASE;
    function JavaObject: TObject;
    constructor Create;
        function getIconLayer: TAllBinaryLayer; virtual;
        function getAnimationInterface: TAnimation; virtual;
        function getPickedUpLayerType: TPickedUpLayerType; virtual;
  end;

implementation

{AB:CODE}
class procedure TPickedUpLayerInterfaceFactoryBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PICKED_UP_LAYER_FACTORY_BASE := TPickedUpLayerInterfaceFactoryBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPickedUpLayerInterfaceFactoryBase.abRead_NULL_PICKED_UP_LAYER_FACTORY_BASE: TPickedUpLayerInterfaceFactoryBase;
begin
  abInitStatics();
  Result := abValue_NULL_PICKED_UP_LAYER_FACTORY_BASE;
end;


function TPickedUpLayerInterfaceFactoryBase.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TPickedUpLayerInterfaceFactoryBase.Create;
begin
  inherited Create;
end;
    

function TPickedUpLayerInterfaceFactoryBase.getIconLayer: TAllBinaryLayer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TPickedUpLayerInterfaceFactoryBase.getAnimationInterface: TAnimation;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TPickedUpLayerInterfaceFactoryBase.getPickedUpLayerType: TPickedUpLayerType;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTPickedUpLayerInterfaceFactoryBase: TObject;
begin
  Result := TPickedUpLayerInterfaceFactoryBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPickedUpLayerInterfaceFactoryBase, 'org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase', @abConstructTPickedUpLayerInterfaceFactoryBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPickedUpLayerInterfaceFactoryBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

