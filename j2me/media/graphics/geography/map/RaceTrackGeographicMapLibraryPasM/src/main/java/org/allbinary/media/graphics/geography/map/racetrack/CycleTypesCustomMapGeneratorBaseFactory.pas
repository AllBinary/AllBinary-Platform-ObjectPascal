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
// AB:CYCLE TYPES CustomMapGeneratorBaseFactory RaceTrackGeographicMap
// The units CustomMapGeneratorBaseFactory RaceTrackGeographicMap use each other in their interface sections, so their types are declared together here.
unit CycleTypesCustomMapGeneratorBaseFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CustomMapGeneratorBase, GeographicMapCellPosition, GeographicMapCellPositionBaseFactory, GeographicMapCellPositionFactoryInterface, GeographicMapCellTypeFactory, RaceTrackInfo, RaceTrackData, AllBinaryTiledLayerFactoryInterface, BaseRaceTrackGeographicMap;

type
  { Forward declarations like C++ so the cycle members can refer to each other }
  TCustomMapGeneratorBaseFactory = class;
  TRaceTrackGeographicMap = class;
  {AB:TYPES}
  { CustomMapGeneratorBaseFactory }
  TCustomMapGeneratorBaseFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCustomMapGeneratorBaseFactory;
    class function abRead_instance: TCustomMapGeneratorBaseFactory; static;
    class property instance: TCustomMapGeneratorBaseFactory read abRead_instance;
        class function getInstance: TCustomMapGeneratorBaseFactory; static;
        constructor Create;
        function create_(raceTrackGeographicMap_: TRaceTrackGeographicMap): TCustomMapGeneratorBase; virtual;
  end;

  { RaceTrackGeographicMap }
  TRaceTrackGeographicMap = class(TBaseRaceTrackGeographicMap)
  public
    customMapGenerator: TCustomMapGeneratorBase;
    procedure InitFields;
        constructor Create(raceTrackInfo_: TRaceTrackInfo; raceTrackData_: TRaceTrackData; tiledLayerFactoryInterface: IAllBinaryTiledLayerFactoryInterface; geographicMapCellPositionFactoryInterface_: IGeographicMapCellPositionFactoryInterface; geographicMapCellPositionBaseFactory_: TGeographicMapCellPositionBaseFactory; geographicMapCellTypeFactory_: TGeographicMapCellTypeFactory; customMapGeneratorBaseFactory_: TCustomMapGeneratorBaseFactory);
        function getCustomMapGenerator: TCustomMapGeneratorBase; virtual;
        function isValid(geographicMapCellPosition_: TGeographicMapCellPosition): Boolean; virtual;
  end;


implementation
uses
  BasicGeographicMapFactory, StringMaker;


{AB:CODE}
class procedure TCustomMapGeneratorBaseFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCustomMapGeneratorBaseFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCustomMapGeneratorBaseFactory.abRead_instance: TCustomMapGeneratorBaseFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TCustomMapGeneratorBaseFactory.getInstance: TCustomMapGeneratorBaseFactory;
begin
        Exit(TCustomMapGeneratorBaseFactory.instance);
end;
    

constructor TCustomMapGeneratorBaseFactory.Create;
begin
    inherited Create;
end;
    

// throws Exception
function TCustomMapGeneratorBaseFactory.create_(raceTrackGeographicMap_: TRaceTrackGeographicMap): TCustomMapGeneratorBase;
begin
        Exit(TCustomMapGeneratorBase.Create());
end;

function abConstructTCustomMapGeneratorBaseFactory: TObject;
begin
  Result := TCustomMapGeneratorBaseFactory.Create;
end;


procedure TRaceTrackGeographicMap.InitFields;
begin
  
end;
    

constructor TRaceTrackGeographicMap.Create(raceTrackInfo_: TRaceTrackInfo; raceTrackData_: TRaceTrackData; tiledLayerFactoryInterface: IAllBinaryTiledLayerFactoryInterface; geographicMapCellPositionFactoryInterface_: IGeographicMapCellPositionFactoryInterface; geographicMapCellPositionBaseFactory_: TGeographicMapCellPositionBaseFactory; geographicMapCellTypeFactory_: TGeographicMapCellTypeFactory; customMapGeneratorBaseFactory_: TCustomMapGeneratorBaseFactory);
begin
        inherited Create(raceTrackInfo_, raceTrackData_, tiledLayerFactoryInterface.getInstance(raceTrackInfo_, raceTrackData_), TBasicGeographicMapFactory.Create().getInstance(raceTrackInfo_, raceTrackData_, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface_, geographicMapCellTypeFactory_), geographicMapCellPositionFactoryInterface_, geographicMapCellPositionBaseFactory_, geographicMapCellTypeFactory_);
        InitFields;
        Self.customMapGenerator := customMapGeneratorBaseFactory_.create_(Self);
end;
    

function TRaceTrackGeographicMap.getCustomMapGenerator: TCustomMapGeneratorBase;
begin
        Exit(Self.customMapGenerator);
end;
    

// throws Exception
function TRaceTrackGeographicMap.isValid(geographicMapCellPosition_: TGeographicMapCellPosition): Boolean;
var
  customMapArray: TArray<TArray<Integer>>;
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        customMapArray := Self.customMapGenerator.getCustomMapArray();
        if (geographicMapCellPosition_.getColumn()) >= (System.Length(customMapArray[0])) then begin
            stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
            stringBuffer.append('Column: ');
            stringBuffer.appendint(Integer(TJava.ToIntegral(geographicMapCellPosition_.getColumn())));
            stringBuffer.append(' not in: ');
            stringBuffer.appendint(System.Length(customMapArray[0]));
            Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), Self.commonStrings.IS_VALID);
            if (geographicMapCellPosition_.getColumn()) = (System.Length(customMapArray[0])) then begin
                Exit(True);
            end else begin
                Exit(False);
            end;
        end else if (geographicMapCellPosition_.getRow()) > (System.Length(customMapArray)) then begin
            stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
            stringBuffer.append('Row: ');
            stringBuffer.appendint(Integer(TJava.ToIntegral(geographicMapCellPosition_.getRow())));
            stringBuffer.append(' not in: ');
            stringBuffer.appendint(System.Length(customMapArray));
            Self.logUtil.putF(stringBuffer.toString(), TJava.Box(Self), Self.commonStrings.IS_VALID);
            if (geographicMapCellPosition_.getRow()) = (System.Length(customMapArray)) then begin
                Exit(True);
            end else begin
                Exit(False);
            end;
        end;
        Exit(True);
    finally
        stringBuffer.Free;
    end;
end;


initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCustomMapGeneratorBaseFactory, 'org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory', @abConstructTCustomMapGeneratorBaseFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCustomMapGeneratorBaseFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory', JClinitException);
  end;
  TJava.ClinitRan;
  TJava.RegisterJavaType(TRaceTrackGeographicMap, 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap', nil);
  TJava.ClinitRan;
  {AB:END}

end.
