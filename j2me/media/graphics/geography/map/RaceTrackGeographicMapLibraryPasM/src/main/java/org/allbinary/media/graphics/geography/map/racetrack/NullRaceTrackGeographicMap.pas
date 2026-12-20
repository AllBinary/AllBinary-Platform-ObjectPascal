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
// package org.allbinary.media.graphics.geography.map.racetrack
unit NullRaceTrackGeographicMap;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryTiledLayer, BasicColor, ABLayer, BasicGeographicMapCellPositionFactory, GeographicMapCellPosition, GeographicMapCellPositionFactoryInterface, GeographicMapCellType, RaceTrackInfo, RaceTrackData, RaceTrackGeographicMapInterface, GeographicMapInterface;

type
  {AB:TYPES}
  TNullRaceTrackGeographicMap = class(TInterfacedObject, IRaceTrackGeographicMapInterface, IGeographicMapInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_RACE_TRACK_GEOGRAPHIC_MAP: TNullRaceTrackGeographicMap;
    class function abRead_NULL_RACE_TRACK_GEOGRAPHIC_MAP: TNullRaceTrackGeographicMap; static;
    class property NULL_RACE_TRACK_GEOGRAPHIC_MAP: TNullRaceTrackGeographicMap read abRead_NULL_RACE_TRACK_GEOGRAPHIC_MAP;
    function JavaObject: TObject;
    constructor Create;
        function getId: Integer; virtual;
        function getName: string; virtual;
        procedure reset; virtual;
        function getAllBinaryTiledLayer: TAllBinaryTiledLayer; virtual;
        function getCellPositionsAt(layer: TABLayer; currentCellPositionArray: TArray<TArray<TGeographicMapCellPosition>>; cellPositionArray: TArray<TArray<TGeographicMapCellPosition>>): Boolean; virtual;
        function getCellPositionAtXY(x: Integer; y: Integer): TGeographicMapCellPosition; virtual;
        function getCellPositionAtXYNoThrow(x: Integer; y: Integer): TGeographicMapCellPosition; virtual;
        function getCellTypeFromMapCellTypeInt(cellTypeId: Integer): Integer; virtual;
        function getCellTypeAtXY(x: Integer; y: Integer): TGeographicMapCellType; virtual;
        function getCellTypeAt(geographicMapCellPosition_: TGeographicMapCellPosition): TGeographicMapCellType; virtual;
        function getGeographicMapCellPositionFactory: TBasicGeographicMapCellPositionFactory; virtual;
        function getGeographicMapCellPositionFactoryInterface: IGeographicMapCellPositionFactoryInterface; virtual;
        function getForegroundBasicColor: TBasicColor; virtual;
        function getBackgroundBasicColor: TBasicColor; virtual;
        function getRaceTrackInfo: TRaceTrackInfo; virtual;
        procedure setRaceTrackInfo(aRaceTrackInfo: TRaceTrackInfo); virtual;
        function getRaceTrackData: TRaceTrackData; virtual;
        procedure setRaceTrackData(raceTrackData_: TRaceTrackData); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullRaceTrackGeographicMap.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_RACE_TRACK_GEOGRAPHIC_MAP := TNullRaceTrackGeographicMap.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullRaceTrackGeographicMap.abRead_NULL_RACE_TRACK_GEOGRAPHIC_MAP: TNullRaceTrackGeographicMap;
begin
  abInitStatics();
  Result := abValue_NULL_RACE_TRACK_GEOGRAPHIC_MAP;
end;


function TNullRaceTrackGeographicMap.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullRaceTrackGeographicMap.Create;
begin
  inherited Create;
end;
    

function TNullRaceTrackGeographicMap.getId: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getName: string;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullRaceTrackGeographicMap.reset;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getAllBinaryTiledLayer: TAllBinaryTiledLayer;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullRaceTrackGeographicMap.getCellPositionsAt(layer: TABLayer; currentCellPositionArray: TArray<TArray<TGeographicMapCellPosition>>; cellPositionArray: TArray<TArray<TGeographicMapCellPosition>>): Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullRaceTrackGeographicMap.getCellPositionAtXY(x: Integer; y: Integer): TGeographicMapCellPosition;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullRaceTrackGeographicMap.getCellPositionAtXYNoThrow(x: Integer; y: Integer): TGeographicMapCellPosition;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getCellTypeFromMapCellTypeInt(cellTypeId: Integer): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullRaceTrackGeographicMap.getCellTypeAtXY(x: Integer; y: Integer): TGeographicMapCellType;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TNullRaceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition_: TGeographicMapCellPosition): TGeographicMapCellType;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getGeographicMapCellPositionFactory: TBasicGeographicMapCellPositionFactory;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getGeographicMapCellPositionFactoryInterface: IGeographicMapCellPositionFactoryInterface;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getForegroundBasicColor: TBasicColor;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getBackgroundBasicColor: TBasicColor;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getRaceTrackInfo: TRaceTrackInfo;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullRaceTrackGeographicMap.setRaceTrackInfo(aRaceTrackInfo: TRaceTrackInfo);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRaceTrackGeographicMap.getRaceTrackData: TRaceTrackData;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullRaceTrackGeographicMap.setRaceTrackData(raceTrackData_: TRaceTrackData);
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTNullRaceTrackGeographicMap: TObject;
begin
  Result := TNullRaceTrackGeographicMap.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullRaceTrackGeographicMap, 'org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap', @abConstructTNullRaceTrackGeographicMap);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullRaceTrackGeographicMap.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

