{
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// AB:CYCLE TYPES RTSFormInput RTSPlayerLayerInterface
// The units RTSFormInput RTSPlayerLayerInterface use each other in their interface sections, so their types are declared together here.
unit CycleTypesRTSFormInput;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GroupCommonFactory, ABCustomItem, LogUtil, Group, AllBinaryGameLayerManager, CollidableDestroyableDamageableLayer, GPoint, AllBinaryLayerManager, GeographicMapCellPosition, ABHashtable, GameNotificationHudCompositeInterface, BuildMenuCompositeInterface, Capital, DestroyedEventListenerInterface, PlayerGameInputCompositeInterface, TickableInterface, Sound, ScrollSelectionForm, PlayerGameInput, DestroyedEvent, AllBinaryEventObject, BasicArrayList, GeographicMapCellPositionAreaBase, SelectionHudPaintable, PathFindingLayerInterface, RTSLayer2LogHelper, AllBinaryLayer, CaptionAnimationHelperBase, TrackingEvent, Waypoint2LogHelper, WaypointBehaviorBase, WaypointLogHelper, WaypointRunnableLogHelper, GeographicMapCellHistory, PlayerOwnedRTSLayers;

type
  { Forward declarations like C++ so the cycle members can refer to each other }
  TRTSFormInput = class;
  IRTSPlayerLayerInterface = interface;
  TRTSPlayerLayerInterface = IRTSPlayerLayerInterface;
  {AB:TYPES}
  { RTSFormInput }
  TRTSFormInput = class(TObject)
  public
    logUtil: TLogUtil;
    groupCommonFactory: TGroupCommonFactory;
    hashtable: TABHashtable<TObject, TObject>;
    newUnconstructedRTSLayerInterfaceArray: TArray<TCollidableDestroyableDamageableLayer>;
    groupInterfaceArray: TArray<TGroup>;
    selectedGeographicCellPosition: TGeographicMapCellPosition;
    stickyItemSelected: Boolean;
    selectedStickyItemIndex: Integer;
    selectedStickyItem: TABCustomItem;
    procedure InitFields;
        constructor Create(groupInterfaceArray: TArray<TGroup>);
        procedure setAllBinaryGameLayerManager(allBinaryGameLayerManager_: TAllBinaryGameLayerManager); virtual;
        procedure processAtPoint(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; point: TGPoint); virtual;
        procedure process(layerManager: TAllBinaryLayerManager); virtual;
        procedure processGameSpecific(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; item: TABCustomItem; index: Integer); virtual;
        function processSticky(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; point: TGPoint): Boolean; virtual;
        procedure processStickyGameSpecific(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; item: TABCustomItem; index: Integer); virtual;
        function getItemAt(rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; point: TGPoint): TABCustomItem; virtual;
        function getIndexAt(rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; point: TGPoint): Integer; virtual;
        function getInstance(layerManager: TAllBinaryLayerManager; aItem: TABCustomItem; geographicMapCellPosition_: TGeographicMapCellPosition): TCollidableDestroyableDamageableLayer; virtual;
        function getSelectedGeographicCellPosition: TGeographicMapCellPosition; virtual;
        procedure setSelectedGeographicCellPosition(selectedGeographicCellPosition: TGeographicMapCellPosition); virtual;
        function isStickyItemSelected: Boolean; virtual;
        procedure setStickyItemSelected(stickyItemSelected: Boolean); virtual;
        function getSelectedStickyItem: TABCustomItem; virtual;
        procedure setSelectedStickyItem(selectedStickyItem: TABCustomItem); virtual;
        function getSelectedStickyItemIndex: Integer; virtual;
        procedure setSelectedStickyItemIndex(selectedStickyItemIndex: Integer); virtual;
        function getHashtable: TABHashtable<TObject, TObject>; virtual;
  end;

  { RTSPlayerLayerInterface }
  IRTSPlayerLayerInterface = interface(IGameNotificationHudCompositeInterface) ['IRTSPlayerLayerInterface']
        function getCapital: TCapital;
        function getRTSFormInput: TRTSFormInput;
        procedure add(sound_: TSound);
        function getPlayerOwnedRTSLayers: TPlayerOwnedRTSLayers;
        function implmentsArtificialIntelligenceCompositeInterface: Boolean;
        function getBuildingScrollSelectionForm: TScrollSelectionForm; overload;
        function getCurrentScrollSelectionForm: TScrollSelectionForm; overload;
        procedure setCurrentScrollSelectionForm(currentScrollSelectionForm: TScrollSelectionForm); overload;
        function getPlayerGameInput: TPlayerGameInput; overload;
        procedure initInputProcessors; overload;
        procedure processInput(layerManager: TAllBinaryLayerManager); overload;
        function getName: string; overload;
        procedure onDestroyed(destroyedEvent_: TDestroyedEvent); overload;
        procedure onEvent(eventObject: TAllBinaryEventObject); overload;
        procedure processTick(allBinaryLayerManager_: TAllBinaryLayerManager); overload;
        function getEndGeographicMapCellPositionList: TBasicArrayList; overload;
        function getGeographicMapCellPositionArea: TGeographicMapCellPositionAreaBase; overload;
        function getHudPaintable: TSelectionHudPaintable; overload;
        function getParentLayer: IPathFindingLayerInterface; overload;
        function getRTSLayer2LogHelper: TRTSLayer2LogHelper; overload;
        procedure handleCost(ownerLayer: IPathFindingLayerInterface); overload;
        procedure setTarget(targetGameLayer: IPathFindingLayerInterface); overload;
        function shouldHandleStartSameAsEnd: Boolean; overload;
        procedure allStop; overload;
        function buildingChase(allbinaryLayer_: TAllBinaryLayer; cellPosition: TGeographicMapCellPosition): Boolean; overload;
        function getCaptionAnimationHelper: TCaptionAnimationHelperBase; overload;
        function getCurrentGeographicMapCellPosition: TGeographicMapCellPosition; overload;
        function getMoveOutOfBuildAreaPath(geographicMapCellPosition_: TGeographicMapCellPosition): TBasicArrayList; overload;
        function getSurroundingGeographicMapCellPositionList: TBasicArrayList; overload;
        function getTopLeftGeographicMapCellPosition: TGeographicMapCellPosition; overload;
        function getTrackingEvent: TTrackingEvent; overload;
        function getWaypoint2LogHelper: TWaypoint2LogHelper; overload;
        function getWaypointBehavior: TWaypointBehaviorBase; overload;
        function getWaypointLogHelper: TWaypointLogHelper; overload;
        function getWaypointRunnableLogHelper: TWaypointRunnableLogHelper; overload;
        procedure init(geographicMapCellHistory_: TGeographicMapCellHistory; geographicMapCellPositionBasicArrayList: TBasicArrayList); overload;
        function isSelected: Boolean; overload;
        function isShowMoreCaptionStates: Boolean; overload;
        function isWaypointListEmptyOrOnlyTargets: Boolean; overload;
        procedure setClosestGeographicMapCellHistory(pathsList: TBasicArrayList); overload;
        procedure setLoad(resource: Integer); overload;
        function shouldAddWaypointFromBuilding: Boolean; overload;
        procedure teleportTo(geographicMapCellPosition_: TGeographicMapCellPosition); overload;
        procedure trackTo(reason: string); overload;
        procedure trackToDXY(dx: Integer; dy: Integer); overload;
        function getSourceId: Integer; overload;
        function getGroupInterface: TArray<TGroup>; overload;
        function isDestroyed: Boolean; overload;
  end;


implementation
uses
  RTSLayer, LayerInterfaceFactoryImageItem, DirectionFactory, LayerInterfaceFactoryInterface, StdUtil, StringMaker, StringUtil, SimpleGeographicMapCellPositionFactory;


{AB:CODE}

procedure TRTSFormInput.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.groupCommonFactory := TGroupCommonFactory.getInstance();
  Self.hashtable := TStdUtil.getInstance().createHashtable();
  Self.newUnconstructedRTSLayerInterfaceArray := TJava.NewArray<TCollidableDestroyableDamageableLayer>(7);
  
  Self.selectedGeographicCellPosition := TSimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
  
  
  Self.selectedStickyItem := TABCustomItem.getNullInstance();
end;
    

constructor TRTSFormInput.Create(groupInterfaceArray: TArray<TGroup>);
var
  size: Integer;
  index: Integer;
begin
    inherited Create;
    InitFields;
        size := System.Length(Self.newUnconstructedRTSLayerInterfaceArray);
        for index := 0 to size - 1 do begin
            Self.newUnconstructedRTSLayerInterfaceArray[index] := TCollidableDestroyableDamageableLayer.getNullInstance();
        end;
        Self.groupInterfaceArray := groupInterfaceArray;
        Self.hashtable.put(TJava.Box(TDirectionFactory.getInstance().NAME), TJava.Box(TDirectionFactory.getInstance().DOWN));
        if (groupInterfaceArray) <> (nil) then begin
            Self.hashtable.put(TJava.Box(Self.groupCommonFactory.ID), TJava.BoxArray<TGroup>(groupInterfaceArray));
        end;
end;
    

// throws Exception
procedure TRTSFormInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager_: TAllBinaryGameLayerManager);
begin
end;
    

// throws Exception
procedure TRTSFormInput.processAtPoint(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; point: TGPoint);
var
  index: Integer;
  scrollSelectionForm_: TScrollSelectionForm;
  item: TABCustomItem;
begin
        index := Self.getIndexAt(rtsPlayerLayerInterface_, point);
        if (index) < (0) then begin
            Exit;
        end;
        scrollSelectionForm_ := rtsPlayerLayerInterface_.getCurrentScrollSelectionForm();
        item := scrollSelectionForm_.get(index);
        if (item) = (nil) then begin
            Exit;
        end;
        Self.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface_, layerManager, item, index);
end;
    

// throws Exception
procedure TRTSFormInput.process(layerManager: TAllBinaryLayerManager);
begin
        Self.setAllBinaryGameLayerManager(TAllBinaryGameLayerManager(TJava.ToObject(layerManager)));
end;
    

// throws Exception
procedure TRTSFormInput.processGameSpecific(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; item: TABCustomItem; index: Integer);
begin
end;
    

// throws Exception
function TRTSFormInput.processSticky(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; point: TGPoint): Boolean;
var
  index: Integer;
  scrollSelectionForm_: TScrollSelectionForm;
  item: TABCustomItem;
begin
        index := Self.getIndexAt(rtsPlayerLayerInterface_, point);
        if (index) < (0) then begin
            Exit(False);
        end;
        scrollSelectionForm_ := rtsPlayerLayerInterface_.getCurrentScrollSelectionForm();
        item := scrollSelectionForm_.get(index);
        if (item) = (nil) then begin
            Exit(False);
        end;
        Self.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface_, layerManager, item, index);
        Exit(True);
end;
    

// throws Exception
procedure TRTSFormInput.processStickyGameSpecific(associatedRtsLayer: TCollidableDestroyableDamageableLayer; rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; layerManager: TAllBinaryLayerManager; item: TABCustomItem; index: Integer);
begin
end;
    

// throws Exception
function TRTSFormInput.getItemAt(rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; point: TGPoint): TABCustomItem;
var
  scrollSelectionForm_: TScrollSelectionForm;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('Point: ').append(TStringUtil.getInstance().toString(point)).toString(), TJava.Box(Self), 'getItemAt');
        scrollSelectionForm_ := rtsPlayerLayerInterface_.getCurrentScrollSelectionForm();
        Exit(scrollSelectionForm_.getSelectedItem(point));
    finally
        abT1.Free;
    end;
end;
    

// throws Exception
function TRTSFormInput.getIndexAt(rtsPlayerLayerInterface_: IRTSPlayerLayerInterface; point: TGPoint): Integer;
var
  scrollSelectionForm_: TScrollSelectionForm;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('Point: ').append(TStringUtil.getInstance().toString(point)).toString(), TJava.Box(Self), 'getItemAt');
        scrollSelectionForm_ := rtsPlayerLayerInterface_.getCurrentScrollSelectionForm();
        Exit(scrollSelectionForm_.getSelectedIndexForPoint(point));
    finally
        abT1.Free;
    end;
end;
    

// throws Exception
function TRTSFormInput.getInstance(layerManager: TAllBinaryLayerManager; aItem: TABCustomItem; geographicMapCellPosition_: TGeographicMapCellPosition): TCollidableDestroyableDamageableLayer;
var
  item: TLayerInterfaceFactoryImageItem;
  layerInterfaceFactoryInterface_: ILayerInterfaceFactoryInterface;
  cellPoint: TGPoint;
begin
        item := TLayerInterfaceFactoryImageItem(TJava.ToObject(aItem));
        layerInterfaceFactoryInterface_ := item.getLayerInterfaceFactoryInterface();
        cellPoint := geographicMapCellPosition_.getPoint();
        if (layerInterfaceFactoryInterface_) <> (nil) then begin
            Self.hashtable.put(TJava.Box(TAllBinaryGameLayerManager.ID), TJava.Box(layerManager));
            Exit(TRTSLayer(TJava.ToObject(layerInterfaceFactoryInterface_.getNextInstance(Self.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ()))));
        end;
        Exit(TCollidableDestroyableDamageableLayer.getNullInstance());
end;
    

function TRTSFormInput.getSelectedGeographicCellPosition: TGeographicMapCellPosition;
begin
        Exit(Self.selectedGeographicCellPosition);
end;
    

procedure TRTSFormInput.setSelectedGeographicCellPosition(selectedGeographicCellPosition: TGeographicMapCellPosition);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('Selected GeographicMapCellPosition: ').append(selectedGeographicCellPosition.toString()).toString(), TJava.Box(Self), 'setSelectedGeographicCellPosition');
        Self.selectedGeographicCellPosition := selectedGeographicCellPosition;
    finally
        abT1.Free;
    end;
end;
    

function TRTSFormInput.isStickyItemSelected: Boolean;
begin
        Exit(Self.stickyItemSelected);
end;
    

procedure TRTSFormInput.setStickyItemSelected(stickyItemSelected: Boolean);
begin
        Self.stickyItemSelected := stickyItemSelected;
end;
    

function TRTSFormInput.getSelectedStickyItem: TABCustomItem;
begin
        Exit(Self.selectedStickyItem);
end;
    

procedure TRTSFormInput.setSelectedStickyItem(selectedStickyItem: TABCustomItem);
begin
        Self.selectedStickyItem := selectedStickyItem;
end;
    

function TRTSFormInput.getSelectedStickyItemIndex: Integer;
begin
        Exit(Self.selectedStickyItemIndex);
end;
    

procedure TRTSFormInput.setSelectedStickyItemIndex(selectedStickyItemIndex: Integer);
begin
        Self.selectedStickyItemIndex := selectedStickyItemIndex;
end;
    

function TRTSFormInput.getHashtable: TABHashtable<TObject, TObject>;
begin
        Exit(Self.hashtable);
end;



initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSFormInput, 'org.allbinary.game.input.form.RTSFormInput', nil);
  TJava.ClinitRan;
  TJava.ClinitRan;
  {AB:END}

end.
