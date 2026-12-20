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
unit RTSLayerLogHelper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AngleInfo, NamedAngle, GeographicMapCellHistory, GeographicMapCellPosition, BasicArrayList, PathFindingLayerInterface;

type
  {AB:TYPES}
  TRTSLayerLogHelper = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRTSLayerLogHelper;
    class function abRead_instance: TRTSLayerLogHelper; static;
    class property instance: TRTSLayerLogHelper read abRead_instance;
    constructor Create;
        class function getInstance: TRTSLayerLogHelper; static;
        procedure setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList); virtual;
        procedure trackTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; dx: Integer; dy: Integer; reason: string); virtual;
        procedure turnTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer; angleInfo_: TAngleInfo; angle: Integer; movementAngle: TNamedAngle; evading: Boolean; targetAngle: Integer); virtual;
        procedure doneMoving(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure closeEnough(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure movingLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure movingRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure movingUp(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure movingDown(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure currentMoveEnded(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure evade(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure rotateLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure rotateRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure handle(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; movementAngle: TNamedAngle); virtual;
        procedure noRotation(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface); virtual;
        procedure notOnPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; geographicMapCellHistory_: TGeographicMapCellHistory; currentGeographicMapCellPosition: TGeographicMapCellPosition; pathList: TBasicArrayList); virtual;
  end;

implementation

{AB:CODE}
class procedure TRTSLayerLogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRTSLayerLogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRTSLayerLogHelper.abRead_instance: TRTSLayerLogHelper;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TRTSLayerLogHelper.Create;
begin
  inherited Create;
end;
    

class function TRTSLayerLogHelper.getInstance: TRTSLayerLogHelper;
begin
        Exit(TRTSLayerLogHelper.instance);
end;
    

procedure TRTSLayerLogHelper.setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; pathsList: TBasicArrayList);
begin
end;
    

procedure TRTSLayerLogHelper.trackTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; nextUnvisitedPathGeographicMapCellPosition: TGeographicMapCellPosition; dx: Integer; dy: Integer; reason: string);
begin
end;
    

procedure TRTSLayerLogHelper.turnTo(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; dx: Integer; dy: Integer; angleInfo_: TAngleInfo; angle: Integer; movementAngle: TNamedAngle; evading: Boolean; targetAngle: Integer);
begin
end;
    

procedure TRTSLayerLogHelper.doneMoving(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.closeEnough(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.movingLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.movingRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.movingUp(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.movingDown(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.currentMoveEnded(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.evade(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.rotateLeft(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.rotateRight(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.handle(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; movementAngle: TNamedAngle);
begin
end;
    

procedure TRTSLayerLogHelper.noRotation(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface);
begin
end;
    

procedure TRTSLayerLogHelper.notOnPath(associatedAdvancedRTSGameLayer: IPathFindingLayerInterface; geographicMapCellHistory_: TGeographicMapCellHistory; currentGeographicMapCellPosition: TGeographicMapCellPosition; pathList: TBasicArrayList);
begin
end;

function abConstructTRTSLayerLogHelper: TObject;
begin
  Result := TRTSLayerLogHelper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSLayerLogHelper, 'org.allbinary.game.layer.RTSLayerLogHelper', @abConstructTRTSLayerLogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRTSLayerLogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.RTSLayerLogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

