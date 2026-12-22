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
// package org.allbinary.game.layer
unit RTSLayerSelectedLogHelper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, CommonSeps, AngleInfo, NamedAngle, PositionStrings, GeographicMapCellHistory, GeographicMapCellPosition, BasicArrayList, PathFindingLayerInterface, RTSLayerLogHelper;

type
  {AB:TYPES}
  TRTSLayerSelectedLogHelper = class(TRTSLayerLogHelper)
  public
    logUtil: TLogUtil;
    commonSeps: TCommonSeps;
    positionStrings: TPositionStrings;
    TRACKTO_TURNTO: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TRTSLayerSelectedLogHelper;
    class function abRead_instanceC: TRTSLayerSelectedLogHelper; static;
    class property instanceC: TRTSLayerSelectedLogHelper read abRead_instanceC;
    procedure InitFields;
    constructor Create;
        class function getInstance: TRTSLayerSelectedLogHelper; static;
        procedure setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList); override;
        procedure trackTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; dx: Integer; dy: Integer; reason: string); override;
        procedure turnTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer; angleInfo_: TAngleInfo; angle: Integer; movementAngle: TNamedAngle; evading: Boolean; targetAngle: Integer); override;
        procedure doneMoving(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure closeEnough(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure movingLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure movingRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure movingUp(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure movingDown(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure currentMoveEnded(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure evade(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure rotateLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure rotateRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure handle(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; movementAngle: TNamedAngle); override;
        procedure noRotation(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); override;
        procedure notOnPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; geographicMapCellHistory_: TGeographicMapCellHistory; currentGeographicMapCellPosition: TGeographicMapCellPosition; pathList: TBasicArrayList); override;
  end;

implementation
uses
  CommonLabels, StringMaker, StringUtil;


{AB:CODE}

procedure TRTSLayerSelectedLogHelper.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonSeps := TCommonSeps.getInstance();
  Self.positionStrings := TPositionStrings.getInstance();
  Self.TRACKTO_TURNTO := 'trackTo:turnTo';
end;
class procedure TRTSLayerSelectedLogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TRTSLayerSelectedLogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRTSLayerSelectedLogHelper.abRead_instanceC: TRTSLayerSelectedLogHelper;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TRTSLayerSelectedLogHelper.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TRTSLayerSelectedLogHelper.getInstance: TRTSLayerSelectedLogHelper;
begin
        Exit(TRTSLayerSelectedLogHelper.instanceC);
end;
    

procedure TRTSLayerSelectedLogHelper.setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList);
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(TCommonLabels.getInstance().START);
        stringBuffer.appendint(pathsList.size());
        stringBuffer.append(' -> ');
        stringBuffer.append(TStringUtil.getInstance().toString(pathsList));
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'selected: setClosestGeographicMapCellHistory');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.trackTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; dx: Integer; dy: Integer; reason: string);
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(TStringUtil.getInstance().toString(nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append(Self.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(Self.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(reason);
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), 'selected: trackTo');
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.turnTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer; angleInfo_: TAngleInfo; angle: Integer; movementAngle: TNamedAngle; evading: Boolean; targetAngle: Integer);
var
  stringBuffer: TStringMaker;
  angleIncrement: SmallInt;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(' steering - ');
        stringBuffer.append(Self.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(Self.commonSeps.SPACE);
        stringBuffer.append(Self.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(' angle: ');
        stringBuffer.appendint(angle);
        stringBuffer.append(' movementAngle: ');
        stringBuffer.append(movementAngle.name);
        stringBuffer.append(Self.commonSeps.FORWARD_SLASH);
        stringBuffer.appendshort(SmallInt(TJava.ToIntegral(movementAngle.getValue())));
        if (angleInfo_) <> (nil) then begin
            angleIncrement := angleInfo_.getAngleIncrementInfo().getAngleIncrement();
            stringBuffer.append(' angleIncrement: ');
            stringBuffer.appendshort(angleIncrement);
        end;
        stringBuffer.append(' Evading: ');
        stringBuffer.appendboolean(evading);
        Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        stringBuffer.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.doneMoving(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - done moving 0,0').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.closeEnough(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - close enough').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.movingLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - allow movingLeft').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.movingRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - allow movingRight').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.movingUp(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - allow movingUp').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.movingDown(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - allow movingDown').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.currentMoveEnded(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - correct angle, but movement not needed for current deltas so reseting movement angle').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.evade(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - evade').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.rotateLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - rotating left').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.rotateRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - rotating right').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.handle(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; movementAngle: TNamedAngle);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - movementAngle: ').append(movementAngle.name).append(Self.commonSeps.FORWARD_SLASH).appendshort(SmallInt(TJava.ToIntegral(movementAngle.getValue()))).toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.noRotation(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(' steering - Do not rotate').toString(), TJava.Box(Self), Self.TRACKTO_TURNTO);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayerSelectedLogHelper.notOnPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; geographicMapCellHistory_: TGeographicMapCellHistory; currentGeographicMapCellPosition: TGeographicMapCellPosition; pathList: TBasicArrayList);
var
  stringUtil_: TStringUtil;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        stringUtil_ := TStringUtil.getInstance();
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(associatedAdvancedRTSGameLayer.getName()).append(TCommonSeps.getInstance().SPACE).appendint(Integer(TJava.ToIntegral(geographicMapCellHistory_.getTotalVisited()))).append(TCommonSeps.getInstance().SPACE).append(stringUtil_.toString(currentGeographicMapCellPosition)).append(' - trying to move but not on path: ').append(stringUtil_.toString(pathList)).toString(), TJava.Box(Self), 'turnTo');
    finally
        abT1.Free;
    end;
end;

function abConstructTRTSLayerSelectedLogHelper: TObject;
begin
  Result := TRTSLayerSelectedLogHelper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSLayerSelectedLogHelper, 'org.allbinary.game.layer.RTSLayerSelectedLogHelper', @abConstructTRTSLayerSelectedLogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRTSLayerSelectedLogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.RTSLayerSelectedLogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

