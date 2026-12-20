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
// package org.allbinary.game.layer
unit NullVehicleLayer;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, RotationAnimation, Group, BasicDecimal, GeographicMapCellHistory, GeographicMapCellPositionTracking, BasicArrayList, VehicleProperties, VehicleLayerInterface, GroupInterfaceCompositeInterface, LayerInterface, NamedInterface, PaintableInterface, PositionInterface, VehiclePropertiesCompositeInterface;

type
  {AB:TYPES}
  TNullVehicleLayer = class(TInterfacedObject, IVehicleLayerInterface, IGroupInterfaceCompositeInterface, ILayerInterface, INamedInterface, IPaintableInterface, IPositionInterface, IVehiclePropertiesCompositeInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_VEHICLE_LAYER: TNullVehicleLayer;
    class function abRead_NULL_VEHICLE_LAYER: TNullVehicleLayer; static;
    class property NULL_VEHICLE_LAYER: TNullVehicleLayer read abRead_NULL_VEHICLE_LAYER;
    function JavaObject: TObject;
    constructor Create;
        function getName: string; virtual;
        function getGroupInterface: TArray<TGroup>; virtual;
        procedure setPosition(x: Integer; y: Integer; z: Integer); virtual;
        function getHeight: Integer; virtual;
        function getWidth: Integer; virtual;
        function getHalfHeight: Integer; virtual;
        function getHalfWidth: Integer; virtual;
        function getXP: Integer; virtual;
        function getYP: Integer; virtual;
        function getZP: Integer; virtual;
        function getX2: Integer; virtual;
        function getY2: Integer; virtual;
        function getZ2: Integer; virtual;
        function isVisible: Boolean; virtual;
        procedure moveDXYZ(dx: Integer; dy: Integer; dz: Integer); virtual;
        procedure setVisible(visible: Boolean); virtual;
        function implmentsTickableInterface: Boolean; virtual;
        function implmentsCollidableInterface: Boolean; virtual;
        function implmentsGameInputInterface: Boolean; virtual;
        function implmentsArtificialIntelligenceCompositeInterface: Boolean; virtual;
        function getType: Integer; virtual;
        function getVehicleProperties: TVehicleProperties; virtual;
        function getGameKeyEventList: TBasicArrayList; virtual;
        function getSpeedBasicDecimal: TBasicDecimal; virtual;
        function isReadyForExplosion: Boolean; virtual;
        function getRotationAnimationInterface: TRotationAnimation; virtual;
        procedure setRotationAnimationInterface(animationInterface: TRotationAnimation); virtual;
        function isDestroyed: Boolean; virtual;
        function isFinish: Boolean; virtual;
        function getFinalPosition: Integer; virtual;
        procedure handleFinish; virtual;
        function getGeographicMapCellPositionTracking: TGeographicMapCellPositionTracking; virtual;
        function getGeographicMapCellHistoryArray: TArray<TGeographicMapCellHistory>; virtual;
        procedure setGeographicMapCellHistoryArray(geographicMapCellHistory: TArray<TGeographicMapCellHistory>); virtual;
        procedure paint(graphics_: TGraphics); virtual;
        procedure paintThreed(graphics_: TGraphics); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullVehicleLayer.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_VEHICLE_LAYER := TNullVehicleLayer.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullVehicleLayer.abRead_NULL_VEHICLE_LAYER: TNullVehicleLayer;
begin
  abInitStatics();
  Result := abValue_NULL_VEHICLE_LAYER;
end;


function TNullVehicleLayer.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullVehicleLayer.Create;
begin
  inherited Create;
end;
    

function TNullVehicleLayer.getName: string;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getGroupInterface: TArray<TGroup>;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullVehicleLayer.setPosition(x: Integer; y: Integer; z: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getHeight: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getWidth: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getHalfHeight: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getHalfWidth: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getXP: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getYP: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getZP: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getX2: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getY2: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getZ2: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.isVisible: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullVehicleLayer.moveDXYZ(dx: Integer; dy: Integer; dz: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullVehicleLayer.setVisible(visible: Boolean);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.implmentsTickableInterface: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.implmentsCollidableInterface: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.implmentsGameInputInterface: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.implmentsArtificialIntelligenceCompositeInterface: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getType: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getVehicleProperties: TVehicleProperties;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getGameKeyEventList: TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getSpeedBasicDecimal: TBasicDecimal;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.isReadyForExplosion: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getRotationAnimationInterface: TRotationAnimation;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullVehicleLayer.setRotationAnimationInterface(animationInterface: TRotationAnimation);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.isDestroyed: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.isFinish: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getFinalPosition: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullVehicleLayer.handleFinish;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getGeographicMapCellPositionTracking: TGeographicMapCellPositionTracking;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullVehicleLayer.getGeographicMapCellHistoryArray: TArray<TGeographicMapCellHistory>;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullVehicleLayer.setGeographicMapCellHistoryArray(geographicMapCellHistory: TArray<TGeographicMapCellHistory>);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullVehicleLayer.paint(graphics_: TGraphics);
begin
end;
    

procedure TNullVehicleLayer.paintThreed(graphics_: TGraphics);
begin
end;

function abConstructTNullVehicleLayer: TObject;
begin
  Result := TNullVehicleLayer.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullVehicleLayer, 'org.allbinary.game.layer.NullVehicleLayer', @abConstructTNullVehicleLayer);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullVehicleLayer.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.NullVehicleLayer', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

