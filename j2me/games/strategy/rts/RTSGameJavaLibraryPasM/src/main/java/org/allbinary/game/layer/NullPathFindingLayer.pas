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
unit NullPathFindingLayer;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CaptionAnimationHelperBase, Group, Waypoint2LogHelper, WaypointLogHelper, WaypointRunnableLogHelper, TrackingEvent, AllBinaryLayer, GeographicMapCellHistory, GeographicMapCellPosition, BasicArrayList, GeographicMapCellPositionAreaBase, SelectionHudPaintable, PathFindingLayerInterface, RTSLayer2LogHelper, WaypointBehaviorBase, DestroyableInterface, GameKeyEventSourceInterface, GroupInterfaceCompositeInterface, NamedInterface, WaypointLayerInterface;

type
  {AB:TYPES}
  TNullPathFindingLayer = class(TInterfacedObject, IPathFindingLayerInterface, IDestroyableInterface, IGameKeyEventSourceInterface, IGroupInterfaceCompositeInterface, INamedInterface, IWaypointLayerInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PATH_FINDING_LAYER: TNullPathFindingLayer;
    class function abRead_NULL_PATH_FINDING_LAYER: TNullPathFindingLayer; static;
    class property NULL_PATH_FINDING_LAYER: TNullPathFindingLayer read abRead_NULL_PATH_FINDING_LAYER;
    function JavaObject: TObject;
    constructor Create;
        function getName: string; virtual;
        function getEndGeographicMapCellPositionList: TBasicArrayList; virtual;
        function shouldHandleStartSameAsEnd: Boolean; virtual;
        function getGeographicMapCellPositionArea: TGeographicMapCellPositionAreaBase; virtual;
        function getHudPaintable: TSelectionHudPaintable; virtual;
        procedure handleCost(ownerLayer: IPathFindingLayerInterface); virtual;
        function getParentLayer: IPathFindingLayerInterface; virtual;
        function getRTSLayer2LogHelper: TRTSLayer2LogHelper; virtual;
        procedure setTarget(targetGameLayer: IPathFindingLayerInterface); virtual;
        procedure init(geographicMapCellHistory_: TGeographicMapCellHistory; geographicMapCellPositionBasicArrayList: TBasicArrayList); virtual;
        function getMoveOutOfBuildAreaPath(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList; virtual;
        procedure setClosestGeographicMapCellHistory(pathsList: TBasicArrayList); virtual;
        procedure teleportTo(geographicMapCellPosition_: TGeographicMapCellPosition); virtual;
        procedure setLoad(resource: Integer); virtual;
        function getSurroundingGeographicMapCellPositionList: TBasicArrayList; virtual;
        function isSelected: Boolean; virtual;
        function shouldAddWaypointFromBuilding: Boolean; virtual;
        function isShowMoreCaptionStates: Boolean; virtual;
        procedure trackTo(reason: string); virtual;
        procedure trackToDXY(dx: Integer; dy: Integer); virtual;
        function buildingChase(allbinaryLayer_: TAllBinaryLayer; cellPosition: TGeographicMapCellPosition): Boolean; virtual;
        function getTrackingEvent: TTrackingEvent; virtual;
        procedure allStop; virtual;
        function isWaypointListEmptyOrOnlyTargets: Boolean; virtual;
        function getCurrentGeographicMapCellPosition: TGeographicMapCellPosition; virtual;
        function getTopLeftGeographicMapCellPosition: TGeographicMapCellPosition; virtual;
        function getCaptionAnimationHelper: TCaptionAnimationHelperBase; virtual;
        function getWaypointBehavior: TWaypointBehaviorBase; virtual;
        function getWaypointLogHelper: TWaypointLogHelper; virtual;
        function getWaypoint2LogHelper: TWaypoint2LogHelper; virtual;
        function getWaypointRunnableLogHelper: TWaypointRunnableLogHelper; virtual;
        function getGroupInterface: TArray<TGroup>; virtual;
        function isDestroyed: Boolean; virtual;
        function getSourceId: Integer; virtual;
  end;

implementation

{AB:CODE}
class procedure TNullPathFindingLayer.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PATH_FINDING_LAYER := TNullPathFindingLayer.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullPathFindingLayer.abRead_NULL_PATH_FINDING_LAYER: TNullPathFindingLayer;
begin
  abInitStatics();
  Result := abValue_NULL_PATH_FINDING_LAYER;
end;


function TNullPathFindingLayer.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullPathFindingLayer.Create;
begin
  inherited Create;
end;
    

function TNullPathFindingLayer.getName: string;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullPathFindingLayer.getEndGeographicMapCellPositionList: TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.shouldHandleStartSameAsEnd: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getGeographicMapCellPositionArea: TGeographicMapCellPositionAreaBase;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getHudPaintable: TSelectionHudPaintable;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullPathFindingLayer.handleCost(ownerLayer: IPathFindingLayerInterface);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getParentLayer: IPathFindingLayerInterface;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getRTSLayer2LogHelper: TRTSLayer2LogHelper;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullPathFindingLayer.setTarget(targetGameLayer: IPathFindingLayerInterface);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullPathFindingLayer.init(geographicMapCellHistory_: TGeographicMapCellHistory; geographicMapCellPositionBasicArrayList: TBasicArrayList);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullPathFindingLayer.setClosestGeographicMapCellHistory(pathsList: TBasicArrayList);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullPathFindingLayer.teleportTo(geographicMapCellPosition_: TGeographicMapCellPosition);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullPathFindingLayer.setLoad(resource: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullPathFindingLayer.getSurroundingGeographicMapCellPositionList: TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.isSelected: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.shouldAddWaypointFromBuilding: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.isShowMoreCaptionStates: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullPathFindingLayer.trackTo(reason: string);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullPathFindingLayer.trackToDXY(dx: Integer; dy: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullPathFindingLayer.buildingChase(allbinaryLayer_: TAllBinaryLayer; cellPosition: TGeographicMapCellPosition): Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getTrackingEvent: TTrackingEvent;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullPathFindingLayer.allStop;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.isWaypointListEmptyOrOnlyTargets: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullPathFindingLayer.getCurrentGeographicMapCellPosition: TGeographicMapCellPosition;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullPathFindingLayer.getTopLeftGeographicMapCellPosition: TGeographicMapCellPosition;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getCaptionAnimationHelper: TCaptionAnimationHelperBase;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getWaypointBehavior: TWaypointBehaviorBase;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getWaypointLogHelper: TWaypointLogHelper;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getWaypoint2LogHelper: TWaypoint2LogHelper;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getWaypointRunnableLogHelper: TWaypointRunnableLogHelper;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getGroupInterface: TArray<TGroup>;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullPathFindingLayer.isDestroyed: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullPathFindingLayer.getSourceId: Integer;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTNullPathFindingLayer: TObject;
begin
  Result := TNullPathFindingLayer.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullPathFindingLayer, 'org.allbinary.game.layer.NullPathFindingLayer', @abConstructTNullPathFindingLayer);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullPathFindingLayer.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.NullPathFindingLayer', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

