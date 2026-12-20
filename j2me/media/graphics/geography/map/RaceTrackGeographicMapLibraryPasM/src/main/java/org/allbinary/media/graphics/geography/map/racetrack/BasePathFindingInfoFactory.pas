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
// package org.allbinary.media.graphics.geography.map.racetrack
unit BasePathFindingInfoFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, AllBinaryTiledLayer, BasicGeographicMap, GeographicMapCellPosition, PathFindingInfo, GeographicMapCellPositionFactoryInitVisitorInterface;

type
  {AB:TYPES}
  TBasePathFindingInfoFactory = class; {AB:FORWARD}
  TRaceTrackGeographicMapCellPositionFactoryInitVisitor = class; {AB:FORWARD}
  TRaceTrackGeographicMapCellPositionFactoryInitVisitor = class(TInterfacedObject, IGeographicMapCellPositionFactoryInitVisitorInterface)
  public
    jouter_RaceTrackGeographicMapCellPositionFactoryInitVisitor: TBasePathFindingInfoFactory;
    startLineId: Integer;
    finishLineId: Integer;
    pathFindingInfoFactory: TBasePathFindingInfoFactory;
    geographicMapInterface: TBasicGeographicMap;
    pathFindingInfo: TPathFindingInfo;
    mapArray: TArray<TArray<Integer>>;
    procedure InitFields;
    function JavaObject: TObject;
        constructor Create(AJOuter: TBasePathFindingInfoFactory; pathFindingInfoFactory: TBasePathFindingInfoFactory; geographicMapInterface: TBasicGeographicMap; pathFindingInfo_: TPathFindingInfo; mapArray: TArray<TArray<Integer>>);
        procedure visit(tiledLayer: TAllBinaryTiledLayer; cellPosition: TGeographicMapCellPosition); virtual;
  end;
  TBasePathFindingInfoFactory = class(TObject)
  public
    logUtil: TLogUtil;
    procedure InitFields;
    constructor Create;
        procedure init(geographicMapInterface: TBasicGeographicMap; pathFindingInfo_: TPathFindingInfo; mapArray: TArray<TArray<Integer>>); virtual;
        procedure addStartPathFindingNode(pathFindingInfo_: TPathFindingInfo; startGeographicMapCellPosition: TGeographicMapCellPosition);
        procedure addEndPathFindingNode(pathFindingInfo_: TPathFindingInfo; endGeographicMapCellPosition: TGeographicMapCellPosition);
        function getInstancePathFindingInfo(geographicMapInterface: TBasicGeographicMap; graphArray: TArray<TArray<Integer>>): TPathFindingInfo; virtual;
  end;

implementation
uses
  RaceTrackRoadsGeographicMapCellHistoryFactory, NullUtil, StringMaker, GeographicMapCellTypeFactory, PathFindingNode, CommonSeps;


{AB:CODE}

procedure TRaceTrackGeographicMapCellPositionFactoryInitVisitor.InitFields;
begin
  
  
  
  
  
  
end;

function TRaceTrackGeographicMapCellPositionFactoryInitVisitor.JavaObject: TObject;
begin
  Result := Self;
end;
    

    constructor TRaceTrackGeographicMapCellPositionFactoryInitVisitor.Create(AJOuter: TBasePathFindingInfoFactory; pathFindingInfoFactory: TBasePathFindingInfoFactory; geographicMapInterface: TBasicGeographicMap; pathFindingInfo_: TPathFindingInfo; mapArray: TArray<TArray<Integer>>);
var
  raceTrackGeographicMapCellTypeFactory: TGeographicMapCellTypeFactory;
begin
        Self.jouter_RaceTrackGeographicMapCellPositionFactoryInitVisitor := AJOuter;
        inherited Create;
        InitFields;
            Self.pathFindingInfoFactory := pathFindingInfoFactory;
            Self.geographicMapInterface := geographicMapInterface;
            Self.pathFindingInfo := pathFindingInfo_;
            Self.mapArray := mapArray;
            raceTrackGeographicMapCellTypeFactory := geographicMapInterface.getGeographicMapCellTypeFactory();
            Self.startLineId := raceTrackGeographicMapCellTypeFactory.getStartType();
            Self.finishLineId := raceTrackGeographicMapCellTypeFactory.getEndType();
end;
    

    // throws Exception
    procedure TRaceTrackGeographicMapCellPositionFactoryInitVisitor.visit(tiledLayer: TAllBinaryTiledLayer; cellPosition: TGeographicMapCellPosition);
var
  row: Integer;
  column: Integer;
  cellTypeId: Integer;
  geographicCellType: Integer;
  raceTrackGeographicMapCellTypeFactory: TGeographicMapCellTypeFactory;
  geographicMapCellTypeFactory_: TGeographicMapCellTypeFactory;
  commonSeps_: TCommonSeps;
begin
            row := cellPosition.getRow();
            column := cellPosition.getColumn();
            try
                cellTypeId := Self.mapArray[row][column];
                geographicCellType := Self.geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId);
                if (geographicCellType) = (Self.startLineId) then begin
                    Self.pathFindingInfoFactory.addStartPathFindingNode(Self.pathFindingInfo, cellPosition);
                end;
                if (geographicCellType) = (Self.finishLineId) then begin
                    if (geographicCellType) = (Self.startLineId) then begin
                        Self.pathFindingInfoFactory.addEndPathFindingNode(Self.pathFindingInfo, Self.geographicMapInterface.getGeographicMapCellPositionFactoryInterface().getInstance(Self.geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()));
                    end else begin
                        Self.pathFindingInfoFactory.addEndPathFindingNode(Self.pathFindingInfo, cellPosition);
                    end;
                end;
                raceTrackGeographicMapCellTypeFactory := Self.geographicMapInterface.getGeographicMapCellTypeFactory();
                geographicMapCellTypeFactory_ := TGeographicMapCellTypeFactory.getInstance();
                if raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory_.get(geographicCellType)) then begin
                    TRaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition);
                end else begin
                end;
            except
                on e: SysUtils.Exception do begin
                commonSeps_ := TCommonSeps.getInstance();
                Self.pathFindingInfoFactory.logUtil.put(TStringMaker.Create().append(commonSeps_.BRACKET_OPEN).appendint(row).append(commonSeps_.BRACKET_CLOSE).append(commonSeps_.BRACKET_OPEN).appendint(column).append('] in [').appendint(System.Length(Self.mapArray)).append(commonSeps_.BRACKET_CLOSE).append(commonSeps_.BRACKET_OPEN).appendint(System.Length(Self.mapArray[0])).append(commonSeps_.BRACKET_CLOSE).toString(), TJava.Box(Self), 'visit', TJava.Box(e));
                raise;
                end;
            end;
end;

procedure TBasePathFindingInfoFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;

constructor TBasePathFindingInfoFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

// throws Exception
procedure TBasePathFindingInfoFactory.init(geographicMapInterface: TBasicGeographicMap; pathFindingInfo_: TPathFindingInfo; mapArray: TArray<TArray<Integer>>);
begin
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(TRaceTrackGeographicMapCellPositionFactoryInitVisitor.Create(Self, Self, geographicMapInterface, pathFindingInfo_, mapArray));
end;
    

// throws Exception
procedure TBasePathFindingInfoFactory.addStartPathFindingNode(pathFindingInfo_: TPathFindingInfo; startGeographicMapCellPosition: TGeographicMapCellPosition);
begin
        pathFindingInfo_.addStartPathFindingNode(TPathFindingNode.Create(TNullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition));
end;
    

// throws Exception
procedure TBasePathFindingInfoFactory.addEndPathFindingNode(pathFindingInfo_: TPathFindingInfo; endGeographicMapCellPosition: TGeographicMapCellPosition);
begin
        pathFindingInfo_.addEndPathFindingNode(TPathFindingNode.Create(TNullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition));
end;
    

// throws Exception
function TBasePathFindingInfoFactory.getInstancePathFindingInfo(geographicMapInterface: TBasicGeographicMap; graphArray: TArray<TArray<Integer>>): TPathFindingInfo;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTBasePathFindingInfoFactory: TObject;
begin
  Result := TBasePathFindingInfoFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasePathFindingInfoFactory, 'org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory', @abConstructTBasePathFindingInfoFactory);
  TJava.ClinitRan;
  {AB:END}

end.

