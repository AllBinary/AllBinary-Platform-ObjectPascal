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
// package org.allbinary.game.behavior.topview
unit GeographicMapTopViewLayerBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, VelocityProperties, AllBinaryLayer, BasicGeographicMap, GeographicMapCellPosition, GeographicMapCellType, BasicArrayList, TopViewGameLayerBehavior;

type
  {AB:TYPES}
  TGeographicMapTopViewLayerBehavior = class(TTopViewGameLayerBehavior)
  public
        constructor Create(maxGravityActionIndex: Integer);
        function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer; x: Integer; y: Integer): TGeographicMapCellPosition; virtual;
        function getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPosition_: TGeographicMapCellPosition; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer): TGeographicMapCellPosition; virtual;
        function getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPositionList: TBasicArrayList; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer): TGeographicMapCellPosition; virtual;
        procedure gravity(velocityProperties_: TVelocityProperties; geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPosition_: TGeographicMapCellPosition); overload; virtual;
        procedure left(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer); virtual;
        function move(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer; x: Integer; y: Integer): Boolean; virtual;
        procedure moveAndLand(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPosition_: TGeographicMapCellPosition; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer; x: Integer; y: Integer); virtual;
        procedure right(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer); virtual;
        function hasSolidBlock(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>): Boolean; virtual;
        function isOffMap(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>): Boolean; virtual;
  end;

implementation
uses
  SimpleGeographicMapCellPositionFactory, BasicTopViewGeographicMapCellTypeFactory;


{AB:CODE}
    

constructor TGeographicMapTopViewLayerBehavior.Create(maxGravityActionIndex: Integer);
begin
        inherited Create(maxGravityActionIndex);
end;
    

// throws Exception
function TGeographicMapTopViewLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer; x: Integer; y: Integer): TGeographicMapCellPosition;
begin
        Exit(TSimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
end;
    

// throws Exception
function TGeographicMapTopViewLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPosition_: TGeographicMapCellPosition; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer): TGeographicMapCellPosition;
begin
        Exit(TSimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
end;
    

// throws Exception
function TGeographicMapTopViewLayerBehavior.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPositionList: TBasicArrayList; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer): TGeographicMapCellPosition;
begin
        Exit(TSimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
end;
    

// throws Exception
procedure TGeographicMapTopViewLayerBehavior.gravity(velocityProperties_: TVelocityProperties; geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPosition_: TGeographicMapCellPosition);
begin
end;
    

// throws Exception
procedure TGeographicMapTopViewLayerBehavior.left(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer);
begin
end;
    

// throws Exception
function TGeographicMapTopViewLayerBehavior.move(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer; x: Integer; y: Integer): Boolean;
begin
        Exit(False);
end;
    

// throws Exception
procedure TGeographicMapTopViewLayerBehavior.moveAndLand(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPosition_: TGeographicMapCellPosition; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer; x: Integer; y: Integer);
begin
end;
    

// throws Exception
procedure TGeographicMapTopViewLayerBehavior.right(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; velocityProperties_: TVelocityProperties; layer: TAllBinaryLayer);
begin
end;
    

function TGeographicMapTopViewLayerBehavior.hasSolidBlock(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>): Boolean;
var
  size: Integer;
  basicTopViewGeographicMapCellTypeFactory_: TBasicTopViewGeographicMapCellTypeFactory;
  index: Integer;
begin
        size := System.Length(geographicMapInterfaceArray);
        
        for index := 0 to size - 1 do begin
            basicTopViewGeographicMapCellTypeFactory_ := TBasicTopViewGeographicMapCellTypeFactory(TJava.ToObject(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()));
            if basicTopViewGeographicMapCellTypeFactory_.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index]) then begin
                Exit(True);
            end;
        end;
        Exit(False);
end;
    

function TGeographicMapTopViewLayerBehavior.isOffMap(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>): Boolean;
var
  size: Integer;
  basicTopViewGeographicMapCellTypeFactory_: TBasicTopViewGeographicMapCellTypeFactory;
  index: Integer;
begin
        size := System.Length(geographicMapInterfaceArray);
        
        for index := 0 to size - 1 do begin
            basicTopViewGeographicMapCellTypeFactory_ := TBasicTopViewGeographicMapCellTypeFactory(TJava.ToObject(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()));
            if basicTopViewGeographicMapCellTypeFactory_.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[index]) then begin
                Exit(True);
            end;
        end;
        Exit(False);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGeographicMapTopViewLayerBehavior, 'org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior', nil);
  TJava.ClinitRan;
  {AB:END}

end.

