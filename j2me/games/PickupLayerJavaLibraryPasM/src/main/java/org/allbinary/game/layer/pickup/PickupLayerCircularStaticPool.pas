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
// package org.allbinary.game.layer.pickup
unit PickupLayerCircularStaticPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayerCircularPool, PickedUpLayerInterface, PickedUpLayerInterfaceFactoryInterface;

type
  {AB:TYPES}
  TPickupLayerCircularStaticPool = class(TAllBinaryLayerCircularPool)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TPickupLayerCircularStaticPool;
    class function abRead_SINGLETON: TPickupLayerCircularStaticPool; static;
    class property SINGLETON: TPickupLayerCircularStaticPool read abRead_SINGLETON write abValue_SINGLETON;
        constructor Create;
        class function getInstance: TPickupLayerCircularStaticPool; overload; static;
        function getInstanceXYZ(pickedUpLayerInterfaceFactoryInterface_: IPickedUpLayerInterfaceFactoryInterface; x: Integer; y: Integer; z: Integer): IPickedUpLayerInterface; virtual;
  end;

implementation
uses
  PickupLayer;


{AB:CODE}
class procedure TPickupLayerCircularStaticPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TPickupLayerCircularStaticPool.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPickupLayerCircularStaticPool.abRead_SINGLETON: TPickupLayerCircularStaticPool;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TPickupLayerCircularStaticPool.Create;
begin
    inherited Create;
end;
    

class function TPickupLayerCircularStaticPool.getInstance: TPickupLayerCircularStaticPool;
begin
        Exit(TPickupLayerCircularStaticPool.SINGLETON);
end;
    

// throws Exception
function TPickupLayerCircularStaticPool.getInstanceXYZ(pickedUpLayerInterfaceFactoryInterface_: IPickedUpLayerInterfaceFactoryInterface; x: Integer; y: Integer; z: Integer): IPickedUpLayerInterface;
var
  pickupLayer_: TPickupLayer;
begin
        pickupLayer_ := TPickupLayer(TJava.ToObject(Self.getNextInstance()));
        pickupLayer_.initXYZ(x, y, z);
        pickupLayer_.init(pickedUpLayerInterfaceFactoryInterface_, pickedUpLayerInterfaceFactoryInterface_.getAnimationInterface());
        Exit(pickupLayer_);
end;

function abConstructTPickupLayerCircularStaticPool: TObject;
begin
  Result := TPickupLayerCircularStaticPool.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPickupLayerCircularStaticPool, 'org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool', @abConstructTPickupLayerCircularStaticPool);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPickupLayerCircularStaticPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

