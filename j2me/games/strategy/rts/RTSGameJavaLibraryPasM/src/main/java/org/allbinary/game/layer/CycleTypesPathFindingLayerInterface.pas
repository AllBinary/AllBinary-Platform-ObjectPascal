{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// AB:CYCLE TYPES WaypointLayerInterface PathFindingLayerInterface RTSLayer2LogHelper Waypoint2LogHelper WaypointBase WaypointBehaviorBase WaypointLogHelper WaypointRunnableLogHelper
// The units WaypointLayerInterface PathFindingLayerInterface RTSLayer2LogHelper Waypoint2LogHelper WaypointBase WaypointBehaviorBase WaypointLogHelper WaypointRunnableLogHelper use each other in their interface sections, so their types are declared together here.
unit CycleTypesPathFindingLayerInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CaptionAnimationHelperBase, TrackingEvent, AllBinaryLayer, GeographicMapCellHistory, GeographicMapCellPosition, BasicArrayList, DestroyableInterface, GroupInterfaceCompositeInterface, GameKeyEventSourceInterface, GeographicMapCellPositionAreaBase, SelectionHudPaintable, Group, AllBinaryGameLayerManager, AllBinaryEventObject, EventListenerInterface, Sound, MultipassState, PathFindingInfo, CollidableDestroyableDamageableLayer, TickableInterface, AllBinaryLayerManager, NamedInterface;

type
  { Forward declarations like C++ so the cycle members can refer to each other }
  IWaypointLayerInterface = interface;
  IPathFindingLayerInterface = interface;
  TRTSLayer2LogHelper = class;
  TWaypoint2LogHelper = class;
  TWaypointBase = class;
  TWaypointBehaviorBase = class;
  TWaypointLogHelper = class;
  TWaypointRunnableLogHelper = class;
  TWaypointLayerInterface = IWaypointLayerInterface;
  TPathFindingLayerInterface = IPathFindingLayerInterface;
  {AB:TYPES}
  { WaypointLayerInterface }
  IWaypointLayerInterface = interface(IJavaObject) ['IWaypointLayerInterface']
        procedure init(geographicMapCellHistory_: TGeographicMapCellHistory; geographicMapCellPositionBasicArrayList: TBasicArrayList);
        function getMoveOutOfBuildAreaPath(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList;
        procedure setClosestGeographicMapCellHistory(pathsList: TBasicArrayList);
        procedure teleportTo(geographicMapCellPosition_: TGeographicMapCellPosition);
        procedure setLoad(resource: Integer);
        function getSurroundingGeographicMapCellPositionList: TBasicArrayList;
        function isSelected: Boolean;
        function shouldAddWaypointFromBuilding: Boolean;
        function isShowMoreCaptionStates: Boolean;
        procedure trackTo(reason: string);
        procedure trackToDXY(dx: Integer; dy: Integer);
        function buildingChase(allbinaryLayer_: TAllBinaryLayer; cellPosition: TGeographicMapCellPosition): Boolean;
        function getTrackingEvent: TTrackingEvent;
        procedure allStop;
        function isWaypointListEmptyOrOnlyTargets: Boolean;
        function getCurrentGeographicMapCellPosition: TGeographicMapCellPosition;
        function getTopLeftGeographicMapCellPosition: TGeographicMapCellPosition;
        function getCaptionAnimationHelper: TCaptionAnimationHelperBase;
        function getWaypointBehavior: TWaypointBehaviorBase;
        function getWaypointLogHelper: TWaypointLogHelper;
        function getWaypoint2LogHelper: TWaypoint2LogHelper;
        function getWaypointRunnableLogHelper: TWaypointRunnableLogHelper;
  end;

  { PathFindingLayerInterface }
  IPathFindingLayerInterface = interface(IWaypointLayerInterface) ['IPathFindingLayerInterface']
        function getEndGeographicMapCellPositionList: TBasicArrayList;
        function shouldHandleStartSameAsEnd: Boolean;
        function getGeographicMapCellPositionArea: TGeographicMapCellPositionAreaBase;
        function getHudPaintable: TSelectionHudPaintable;
        procedure handleCost(ownerLayer: IPathFindingLayerInterface);
        function getParentLayer: IPathFindingLayerInterface;
        function getRTSLayer2LogHelper: TRTSLayer2LogHelper;
        procedure setTarget(targetGameLayer: IPathFindingLayerInterface);
        function getSourceId: Integer; overload;
        function getGroupInterface: TArray<TGroup>; overload;
        function isDestroyed: Boolean; overload;
        function getName: string; overload;
  end;

  { RTSLayer2LogHelper }
  TRTSLayer2LogHelper = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRTSLayer2LogHelper;
    class function abRead_instance: TRTSLayer2LogHelper; static;
    class property instance: TRTSLayer2LogHelper read abRead_instance;
    constructor Create;
        class function getInstance: TRTSLayer2LogHelper; static;
        procedure steeringUp(pathFindingLayerInterface_: IPathFindingLayerInterface); virtual;
        procedure steeringFireOrStop(pathFindingLayerInterface_: IPathFindingLayerInterface); virtual;
        procedure buildingAbove(pathFindingLayerInterface_: IPathFindingLayerInterface); virtual;
        procedure buildingChaseLeft(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); virtual;
        procedure buildingChaseRight(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); virtual;
        procedure buildingDown(pathFindingLayerInterface_: IPathFindingLayerInterface); virtual;
        procedure buildingChaseDown(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); virtual;
        procedure buildingChaseUp(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); virtual;
        procedure buildingLeft; virtual;
        procedure buildingRight; virtual;
  end;

  { Waypoint2LogHelper }
  TWaypoint2LogHelper = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TWaypoint2LogHelper;
    class function abRead_instance: TWaypoint2LogHelper; static;
    class property instance: TWaypoint2LogHelper read abRead_instance;
    constructor Create;
        class function getInstance: TWaypoint2LogHelper; static;
        procedure initRange(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; closeRange: Integer; sensorRange: Integer); virtual;
        procedure processPossibleTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer; isShorterThanCurrentTargetDistance: Boolean; isCurrentTargetDestroyed: Boolean); virtual;
        procedure processSetTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer); virtual;
        procedure processPossibleTargetCloser(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer); virtual;
        procedure setTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer); virtual;
        procedure setTargetPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure setTargetPathIgnoreNewPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase); virtual;
        procedure processWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; targetLayer: IPathFindingLayerInterface; size: Integer); virtual;
        procedure processWaypointTracked(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase); virtual;
        procedure processWaypointTrackedVisit(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; geographicMapCellPosition_: TGeographicMapCellPosition); virtual;
        procedure processWaypointTrackedWithoutProgress(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; reason: string); virtual;
        procedure wander(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure targetDestroyed(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure processTargeting(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer); virtual;
        procedure processTargetingNonWayPoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer); virtual;
        procedure removeWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; waypointLayer: IPathFindingLayerInterface; reason: string); virtual;
        procedure removeWaypointList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; list: TBasicArrayList); virtual;
        procedure removeWaypointClear(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure clearTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure addWaypointFromUser(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure targetMovedSoRetarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
  end;

  { WaypointBase }
  TWaypointBase = class(TInterfacedObject, IEventListenerInterface)
  public
    connectedWaypointList: TBasicArrayList;
    sound: TSound;
    allBinaryGameLayerManagerP: TAllBinaryGameLayerManager;
    class var NULL_WAYPOINT_BASE: TWaypointBase;
    procedure InitFields;
    function JavaObject: TObject;
        constructor Create(sound_: TSound);
        function getSound: TSound; virtual;
        procedure setAllBinaryGameLayerManager(allBinaryGameLayerManager_: TAllBinaryGameLayerManager); virtual;
        function getConnectedWaypointList: TBasicArrayList; virtual;
        procedure onEvent(eventObject: TAllBinaryEventObject); virtual;
        function getPathFindingInfo(geographicMapCellPosition_: TGeographicMapCellPosition): TPathFindingInfo; virtual;
        function getPathsList(geographicMapCellPosition_: TGeographicMapCellPosition; pathFindingInfo_: TPathFindingInfo; multipassState_: TMultipassState): TBasicArrayList; virtual;
        function getPathsListRunnable(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList; virtual;
        function getPathsListFromCacheOnly(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList; virtual;
        procedure visit(unitLayer: IPathFindingLayerInterface); virtual;
        procedure reset; virtual;
        function getType: Integer; virtual;
  end;

  { WaypointBehaviorBase }
  TWaypointBehaviorBase = class(TInterfacedObject, ITickableInterface, INamedInterface)
  public
    ownedWaypointList: TBasicArrayList;
    waypointOverridesAttacking: Boolean;
    waypoint: TWaypointBase;
    steeringVisitorList: TBasicArrayList;
    procedure InitFields;
    function JavaObject: TObject;
        constructor Create;
        function getName: string; virtual;
        function isRunning: Boolean; virtual;
        procedure processTick(allBinaryLayerManager_: TAllBinaryLayerManager); virtual;
        function getOwnedWaypointList: TBasicArrayList; virtual;
        function getWaypoint: TWaypointBase; virtual;
        procedure setWaypoint(waypoint: TWaypointBase); virtual;
        function getSteeringVisitorList: TBasicArrayList; virtual;
        function getMovementLogicAsString: string; virtual;
        function isWaypointListEmptyOrOnlyTargets: Boolean; virtual;
        function isInSensorRange(layerInterface: TCollidableDestroyableDamageableLayer; targetDistance: Integer): Boolean; virtual;
        function getCurrentTargetLayerInterface: TCollidableDestroyableDamageableLayer; virtual;
        function getCurrentTargetingStateString: string; virtual;
        function isTrackingWaypoint: Boolean; virtual;
        function getCurrentPathGeographicMapCellPosition: TGeographicMapCellPosition; virtual;
        function getCurrentGeographicMapCellHistory: TGeographicMapCellHistory; virtual;
        function isWaypointOverridesAttacking: Boolean; virtual;
        function getNextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; virtual;
        function needToMove: Boolean; virtual;
        procedure setWaypointPathsList(waypointPathsList: TBasicArrayList); virtual;
        function getWaypointPathsList: TBasicArrayList; virtual;
        procedure setTarget(layerInterface: IPathFindingLayerInterface); virtual;
        procedure setTargetWithDistance(layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer); virtual;
        procedure clearTarget; virtual;
        procedure updatePathOnTargetMove(reason: string); virtual;
  end;

  { WaypointLogHelper }
  TWaypointLogHelper = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TWaypointLogHelper;
    class function abRead_instance: TWaypointLogHelper; static;
    class property instance: TWaypointLogHelper read abRead_instance;
    constructor Create;
        class function getInstance: TWaypointLogHelper; static;
        procedure onWaypointEvent(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure addWaypointFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure addWaypointFromBuildingList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface; list: TBasicArrayList); virtual;
        procedure insertWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string); virtual;
        procedure insertWaypointList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string; list: TBasicArrayList); virtual;
        procedure setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList); virtual;
        procedure moveAwayFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure needToMove(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior: TWaypointBehaviorBase); virtual;
        procedure setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingCurrentPathGeographicMapCellPosition: TGeographicMapCellPosition; currentPathGeographicMapCellPosition: TGeographicMapCellPosition); virtual;
        procedure setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingNextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition); virtual;
  end;

  { WaypointRunnableLogHelper }
  TWaypointRunnableLogHelper = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TWaypointRunnableLogHelper;
    class function abRead_instance: TWaypointRunnableLogHelper; static;
    class property instance: TWaypointRunnableLogHelper read abRead_instance;
    constructor Create;
        class function getInstance: TWaypointRunnableLogHelper; static;
        procedure start(pathFindingLayerInterface_: IPathFindingLayerInterface); virtual;
        procedure end_(pathFindingLayerInterface_: IPathFindingLayerInterface); virtual;
  end;


implementation
uses
  ForcedLogUtil, EventStrings, NoSound, BasicArrayListD, BasicArrayListS;


{AB:CODE}


class procedure TRTSLayer2LogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRTSLayer2LogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRTSLayer2LogHelper.abRead_instance: TRTSLayer2LogHelper;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TRTSLayer2LogHelper.Create;
begin
  inherited Create;
end;
    

class function TRTSLayer2LogHelper.getInstance: TRTSLayer2LogHelper;
begin
        Exit(TRTSLayer2LogHelper.instance);
end;
    

procedure TRTSLayer2LogHelper.steeringUp(pathFindingLayerInterface_: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayer2LogHelper.steeringFireOrStop(pathFindingLayerInterface_: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayer2LogHelper.buildingAbove(pathFindingLayerInterface_: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayer2LogHelper.buildingChaseLeft(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
begin
end;
    

procedure TRTSLayer2LogHelper.buildingChaseRight(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
begin
end;
    

procedure TRTSLayer2LogHelper.buildingDown(pathFindingLayerInterface_: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayer2LogHelper.buildingChaseDown(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
begin
end;
    

procedure TRTSLayer2LogHelper.buildingChaseUp(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
begin
end;
    

procedure TRTSLayer2LogHelper.buildingLeft;
begin
end;
    

procedure TRTSLayer2LogHelper.buildingRight;
begin
end;

function abConstructTRTSLayer2LogHelper: TObject;
begin
  Result := TRTSLayer2LogHelper.Create;
end;

class procedure TWaypoint2LogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TWaypoint2LogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TWaypoint2LogHelper.abRead_instance: TWaypoint2LogHelper;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TWaypoint2LogHelper.Create;
begin
  inherited Create;
end;
    

class function TWaypoint2LogHelper.getInstance: TWaypoint2LogHelper;
begin
        Exit(TWaypoint2LogHelper.instance);
end;
    

procedure TWaypoint2LogHelper.initRange(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; closeRange: Integer; sensorRange: Integer);
begin
end;
    

procedure TWaypoint2LogHelper.processPossibleTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer; isShorterThanCurrentTargetDistance: Boolean; isCurrentTargetDestroyed: Boolean);
begin
end;
    

procedure TWaypoint2LogHelper.processSetTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer);
begin
end;
    

procedure TWaypoint2LogHelper.processPossibleTargetCloser(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer);
begin
end;
    

procedure TWaypoint2LogHelper.setTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer);
begin
end;
    

procedure TWaypoint2LogHelper.setTargetPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypoint2LogHelper.setTargetPathIgnoreNewPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase);
begin
end;
    

procedure TWaypoint2LogHelper.processWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; targetLayer: IPathFindingLayerInterface; size: Integer);
begin
end;
    

procedure TWaypoint2LogHelper.processWaypointTracked(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase);
begin
end;
    

procedure TWaypoint2LogHelper.processWaypointTrackedVisit(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; geographicMapCellPosition_: TGeographicMapCellPosition);
begin
end;
    

procedure TWaypoint2LogHelper.processWaypointTrackedWithoutProgress(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; reason: string);
begin
end;
    

procedure TWaypoint2LogHelper.wander(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypoint2LogHelper.targetDestroyed(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypoint2LogHelper.processTargeting(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer);
begin
end;
    

procedure TWaypoint2LogHelper.processTargetingNonWayPoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer);
begin
end;
    

procedure TWaypoint2LogHelper.removeWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; waypointLayer: IPathFindingLayerInterface; reason: string);
begin
end;
    

procedure TWaypoint2LogHelper.removeWaypointList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior2: TWaypointBehaviorBase; list: TBasicArrayList);
begin
end;
    

procedure TWaypoint2LogHelper.removeWaypointClear(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypoint2LogHelper.clearTarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypoint2LogHelper.addWaypointFromUser(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypoint2LogHelper.targetMovedSoRetarget(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;

function abConstructTWaypoint2LogHelper: TObject;
begin
  Result := TWaypoint2LogHelper.Create;
end;


procedure TWaypointBase.InitFields;
begin
  Self.connectedWaypointList := TBasicArrayListD.Create();
  
  Self.allBinaryGameLayerManagerP := TAllBinaryGameLayerManager.getNullInstance();
end;

function TWaypointBase.JavaObject: TObject;
begin
  Result := Self;
end;
    

constructor TWaypointBase.Create(sound_: TSound);
begin
    inherited Create;
    InitFields;
        Self.sound := sound_;
end;
    

function TWaypointBase.getSound: TSound;
begin
        Exit(Self.sound);
end;
    

// throws Exception
procedure TWaypointBase.setAllBinaryGameLayerManager(allBinaryGameLayerManager_: TAllBinaryGameLayerManager);
begin
        Self.allBinaryGameLayerManagerP := allBinaryGameLayerManager_;
end;
    

function TWaypointBase.getConnectedWaypointList: TBasicArrayList;
begin
        Exit(Self.connectedWaypointList);
end;
    

procedure TWaypointBase.onEvent(eventObject: TAllBinaryEventObject);
begin
        TForcedLogUtil.log(TEventStrings.getInstance().PERFORMANCE_MESSAGE, TJava.Box(Self));
end;
    

// throws Exception
function TWaypointBase.getPathFindingInfo(geographicMapCellPosition_: TGeographicMapCellPosition): TPathFindingInfo;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TWaypointBase.getPathsList(geographicMapCellPosition_: TGeographicMapCellPosition; pathFindingInfo_: TPathFindingInfo; multipassState_: TMultipassState): TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TWaypointBase.getPathsListRunnable(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TWaypointBase.getPathsListFromCacheOnly(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TWaypointBase.visit(unitLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypointBase.reset;
begin
end;
    

function TWaypointBase.getType: Integer;
begin
        Exit(0);
end;


procedure TWaypointBehaviorBase.InitFields;
begin
  
  Self.waypointOverridesAttacking := True;
  Self.waypoint := TWaypointBase.NULL_WAYPOINT_BASE;
  Self.steeringVisitorList := TBasicArrayListD.Create();
end;

function TWaypointBehaviorBase.JavaObject: TObject;
begin
  Result := Self;
end;
    

constructor TWaypointBehaviorBase.Create;
begin
    inherited Create;
    InitFields;
        Self.ownedWaypointList := TBasicArrayListS.Create(1);
end;
    

function TWaypointBehaviorBase.getName: string;
begin
        Exit(TJava.BinaryName(Self.ClassType));
end;
    

function TWaypointBehaviorBase.isRunning: Boolean;
begin
        Exit(False);
end;
    

// throws Exception
procedure TWaypointBehaviorBase.processTick(allBinaryLayerManager_: TAllBinaryLayerManager);
begin
end;
    

function TWaypointBehaviorBase.getOwnedWaypointList: TBasicArrayList;
begin
        Exit(Self.ownedWaypointList);
end;
    

function TWaypointBehaviorBase.getWaypoint: TWaypointBase;
begin
        Exit(Self.waypoint);
end;
    

procedure TWaypointBehaviorBase.setWaypoint(waypoint: TWaypointBase);
begin
        Self.waypoint := waypoint;
end;
    

function TWaypointBehaviorBase.getSteeringVisitorList: TBasicArrayList;
begin
        Exit(Self.steeringVisitorList);
end;
    

function TWaypointBehaviorBase.getMovementLogicAsString: string;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.isWaypointListEmptyOrOnlyTargets: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.isInSensorRange(layerInterface: TCollidableDestroyableDamageableLayer; targetDistance: Integer): Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.getCurrentTargetLayerInterface: TCollidableDestroyableDamageableLayer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.getCurrentTargetingStateString: string;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.isTrackingWaypoint: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.getCurrentPathGeographicMapCellPosition: TGeographicMapCellPosition;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.getCurrentGeographicMapCellHistory: TGeographicMapCellHistory;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.isWaypointOverridesAttacking: Boolean;
begin
        Exit(Self.waypointOverridesAttacking);
end;
    

function TWaypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.needToMove: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TWaypointBehaviorBase.setWaypointPathsList(waypointPathsList: TBasicArrayList);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TWaypointBehaviorBase.getWaypointPathsList: TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TWaypointBehaviorBase.setTarget(layerInterface: IPathFindingLayerInterface);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TWaypointBehaviorBase.setTargetWithDistance(layerInterface: IPathFindingLayerInterface; anotherTargetDistance: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TWaypointBehaviorBase.clearTarget;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TWaypointBehaviorBase.updatePathOnTargetMove(reason: string);
begin
end;

function abConstructTWaypointBehaviorBase: TObject;
begin
  Result := TWaypointBehaviorBase.Create;
end;

class procedure TWaypointLogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TWaypointLogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TWaypointLogHelper.abRead_instance: TWaypointLogHelper;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TWaypointLogHelper.Create;
begin
  inherited Create;
end;
    

class function TWaypointLogHelper.getInstance: TWaypointLogHelper;
begin
        Exit(TWaypointLogHelper.instance);
end;
    

procedure TWaypointLogHelper.onWaypointEvent(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypointLogHelper.addWaypointFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypointLogHelper.addWaypointFromBuildingList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface; list: TBasicArrayList);
begin
end;
    

procedure TWaypointLogHelper.insertWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string);
begin
end;
    

procedure TWaypointLogHelper.insertWaypointList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string; list: TBasicArrayList);
begin
end;
    

procedure TWaypointLogHelper.setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList);
begin
end;
    

procedure TWaypointLogHelper.moveAwayFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypointLogHelper.needToMove(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior: TWaypointBehaviorBase);
begin
end;
    

procedure TWaypointLogHelper.setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypointLogHelper.setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingCurrentPathGeographicMapCellPosition: TGeographicMapCellPosition; currentPathGeographicMapCellPosition: TGeographicMapCellPosition);
begin
end;
    

procedure TWaypointLogHelper.setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingNextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition);
begin
end;

function abConstructTWaypointLogHelper: TObject;
begin
  Result := TWaypointLogHelper.Create;
end;

class procedure TWaypointRunnableLogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TWaypointRunnableLogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TWaypointRunnableLogHelper.abRead_instance: TWaypointRunnableLogHelper;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TWaypointRunnableLogHelper.Create;
begin
  inherited Create;
end;
    

class function TWaypointRunnableLogHelper.getInstance: TWaypointRunnableLogHelper;
begin
        Exit(TWaypointRunnableLogHelper.instance);
end;
    

procedure TWaypointRunnableLogHelper.start(pathFindingLayerInterface_: IPathFindingLayerInterface);
begin
end;
    

procedure TWaypointRunnableLogHelper.end_(pathFindingLayerInterface_: IPathFindingLayerInterface);
begin
end;

function abConstructTWaypointRunnableLogHelper: TObject;
begin
  Result := TWaypointRunnableLogHelper.Create;
end;


initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  TJava.ClinitRan;
  TJava.RegisterJavaType(TRTSLayer2LogHelper, 'org.allbinary.game.layer.RTSLayer2LogHelper', @abConstructTRTSLayer2LogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRTSLayer2LogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.RTSLayer2LogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  TJava.RegisterJavaType(TWaypoint2LogHelper, 'org.allbinary.game.layer.waypoint.Waypoint2LogHelper', @abConstructTWaypoint2LogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TWaypoint2LogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.Waypoint2LogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  TJava.RegisterJavaType(TWaypointBase, 'org.allbinary.game.layer.waypoint.WaypointBase', nil);
  try
  TWaypointBase.NULL_WAYPOINT_BASE := TWaypointBase.Create(TNoSound.getInstance());
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.WaypointBase', JClinitException);
  end;
  TJava.ClinitRan;
  TJava.RegisterJavaType(TWaypointBehaviorBase, 'org.allbinary.game.layer.WaypointBehaviorBase', @abConstructTWaypointBehaviorBase);
  TJava.ClinitRan;
  TJava.RegisterJavaType(TWaypointLogHelper, 'org.allbinary.game.layer.waypoint.WaypointLogHelper', @abConstructTWaypointLogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TWaypointLogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.WaypointLogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  TJava.RegisterJavaType(TWaypointRunnableLogHelper, 'org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper', @abConstructTWaypointRunnableLogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TWaypointRunnableLogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.
