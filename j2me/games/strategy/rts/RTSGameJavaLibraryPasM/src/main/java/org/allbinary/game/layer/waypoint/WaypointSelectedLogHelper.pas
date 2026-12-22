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
// package org.allbinary.game.layer.waypoint
unit WaypointSelectedLogHelper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PathFindingLayerInterface, WaypointBehaviorBase, CollidableDestroyableDamageableLayer, LogUtil, CommonSeps, StringUtil, GeographicMapCellPosition, BasicArrayList, WaypointLogHelper;

type
  {AB:TYPES}
  TWaypointSelectedLogHelper = class(TWaypointLogHelper)
  public
    logUtil: TLogUtil;
    commonSeps: TCommonSeps;
    stringUtil: TStringUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TWaypointSelectedLogHelper;
    class function abRead_instanceC: TWaypointSelectedLogHelper; static;
    class property instanceC: TWaypointSelectedLogHelper read abRead_instanceC;
    procedure InitFields;
    constructor Create;
        class function getInstance: TWaypointSelectedLogHelper; static;
        procedure onWaypointEvent(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure addWaypointFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure addWaypointFromBuildingList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface; list: TBasicArrayList); override;
        procedure insertWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string); override;
        procedure insertWaypointList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string; list: TBasicArrayList); override;
        procedure setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList); override;
        procedure moveAwayFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure needToMove(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior: TWaypointBehaviorBase); override;
        procedure setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingCurrentPathGeographicMapCellPosition: TGeographicMapCellPosition; currentPathGeographicMapCellPosition: TGeographicMapCellPosition); override;
        procedure setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingNextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition); override;
  end;

implementation
uses
  CommonLabels, StringMaker;


{AB:CODE}

procedure TWaypointSelectedLogHelper.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonSeps := TCommonSeps.getInstance();
  Self.stringUtil := TStringUtil.getInstance();
end;
class procedure TWaypointSelectedLogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TWaypointSelectedLogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TWaypointSelectedLogHelper.abRead_instanceC: TWaypointSelectedLogHelper;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TWaypointSelectedLogHelper.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TWaypointSelectedLogHelper.getInstance: TWaypointSelectedLogHelper;
begin
        Exit(TWaypointSelectedLogHelper.instanceC);
end;
    

procedure TWaypointSelectedLogHelper.onWaypointEvent(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface);
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(' onWaypointEvent: ');
        stringBuffer.append(advancedRTSGameLayer.getName());
        if not TJava.IsNull(advancedRTSGameLayer.getParentLayer()) then begin
            stringBuffer.append(' With Parent: ');
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        end;
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'onWaypointEvent');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.addWaypointFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface);
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(' Adding Waypoint: ');
        stringBuffer.append(advancedRTSGameLayer.getName());
        if not TJava.IsNull(advancedRTSGameLayer.getParentLayer()) then begin
            stringBuffer.append(' With Parent: ');
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        end;
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'selected: onWaypointEvent');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.addWaypointFromBuildingList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; advancedRTSGameLayer: IPathFindingLayerInterface; list: TBasicArrayList);
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(' Waypoints: ');
        stringBuffer.append(Self.stringUtil.toString(list));
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'selected: onWaypointEvent');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.insertWaypoint(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string);
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(' Insert: ');
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(' for Waypoint: ');
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'selected: insertWaypoint');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.insertWaypointList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; index: Integer; rtsLayer: TCollidableDestroyableDamageableLayer; waypointName: string; list: TBasicArrayList);
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(' Insert: ');
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(' Waypoints: ');
        stringBuffer.append(Self.stringUtil.toString(list));
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'selected: insertWaypoint');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList);
var
  size: Integer;
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        size := pathsList.size();
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(TCommonLabels.getInstance().START);
        stringBuffer.appendint(size);
        stringBuffer.append(' -> ');
        stringBuffer.append(Self.stringUtil.toString(pathsList));
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'selected: setRandomGeographicMapCellHistory');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.moveAwayFromBuilding(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' Trying to move away from building').toString(), TJava.Box(Self), 'selected: moveAwayFromBuilding');
    finally
        abT1.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.needToMove(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; unitWaypointBehavior: TWaypointBehaviorBase);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(unitWaypointBehavior.getMovementLogicAsString()).toString(), TJava.Box(Self), 'needToMove');
    finally
        abT1.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' pathsList is null').toString(), TJava.Box(Self), 'setRandomGeographicMapCellHistory');
    finally
        abT1.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingCurrentPathGeographicMapCellPosition: TGeographicMapCellPosition; currentPathGeographicMapCellPosition: TGeographicMapCellPosition);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        if (existingCurrentPathGeographicMapCellPosition) = (nil) then begin
            Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' currentPathGeographicMapCellPosition: ').append(Self.stringUtil.toString(currentPathGeographicMapCellPosition)).toString(), TJava.Box(Self), 'setCurrentPathGeographicMapCellPosition');
        end;
    finally
        abT1.Free;
    end;
end;
    

procedure TWaypointSelectedLogHelper.setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; existingNextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        if (existingNextUnvisitedPathGeographicMapCellPosition) <> (nextUnvisitedPathGeographicMapCellPosition) then begin
            Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' nextUnvisitedPathGeographicMapCellPosition: ').append(Self.stringUtil.toString(nextUnvisitedPathGeographicMapCellPosition)).toString(), TJava.Box(Self), 'setNextUnvisitedPathGeographicMapCellPosition');
        end;
    finally
        abT1.Free;
    end;
end;

function abConstructTWaypointSelectedLogHelper: TObject;
begin
  Result := TWaypointSelectedLogHelper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TWaypointSelectedLogHelper, 'org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper', @abConstructTWaypointSelectedLogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TWaypointSelectedLogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

