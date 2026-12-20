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
// package org.allbinary.game.ag.layer.pickup
unit FallingPickupLayerFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayer, AllBinaryLayerFactoryInterface;

type
  {AB:TYPES}
  TFallingPickupLayerFactory = class(TInterfacedObject, IAllBinaryLayerFactoryInterface)
  public
    function JavaObject: TObject;
    constructor Create;
        function getInstance: TAllBinaryLayer; virtual;
  end;

implementation
uses
  FallingPickupLayer, RemoteInfo;


{AB:CODE}

function TFallingPickupLayerFactory.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TFallingPickupLayerFactory.Create;
begin
  inherited Create;
end;
    

// throws Exception
function TFallingPickupLayerFactory.getInstance: TAllBinaryLayer;
begin
        Exit(TFallingPickupLayer.Create(TRemoteInfo.REMOTE_INFO));
end;

function abConstructTFallingPickupLayerFactory: TObject;
begin
  Result := TFallingPickupLayerFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFallingPickupLayerFactory, 'org.allbinary.game.ag.layer.pickup.FallingPickupLayerFactory', @abConstructTFallingPickupLayerFactory);
  TJava.ClinitRan;
  {AB:END}

end.

