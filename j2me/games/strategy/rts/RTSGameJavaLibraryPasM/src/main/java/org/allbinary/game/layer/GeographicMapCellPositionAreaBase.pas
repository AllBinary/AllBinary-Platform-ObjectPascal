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
unit GeographicMapCellPositionAreaBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicGeographicMap, GeographicMapCellPosition, BasicArrayList, GeographicMapCellPositionAreaInterface;

type
  {AB:TYPES}
  TGeographicMapCellPositionAreaBase = class(TInterfacedObject, IGeographicMapCellPositionAreaInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE: TGeographicMapCellPositionAreaBase;
    class function abRead_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE: TGeographicMapCellPositionAreaBase; static;
    class property NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE: TGeographicMapCellPositionAreaBase read abRead_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE;
    function JavaObject: TObject;
    constructor Create;
        function getNextSurroundingGeographicMapCellPosition: TGeographicMapCellPosition; virtual;
        function getOccupyingGeographicMapCellPositionList: TBasicArrayList; virtual;
        function getSurroundingGeographicMapCellPositionList: TBasicArrayList; virtual;
        procedure update(geographicMapInterface: TBasicGeographicMap); virtual;
  end;

implementation

{AB:CODE}
class procedure TGeographicMapCellPositionAreaBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE := TGeographicMapCellPositionAreaBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGeographicMapCellPositionAreaBase.abRead_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE: TGeographicMapCellPositionAreaBase;
begin
  abInitStatics();
  Result := abValue_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE;
end;


function TGeographicMapCellPositionAreaBase.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TGeographicMapCellPositionAreaBase.Create;
begin
  inherited Create;
end;
    

function TGeographicMapCellPositionAreaBase.getNextSurroundingGeographicMapCellPosition: TGeographicMapCellPosition;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TGeographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList: TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TGeographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList: TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TGeographicMapCellPositionAreaBase.update(geographicMapInterface: TBasicGeographicMap);
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTGeographicMapCellPositionAreaBase: TObject;
begin
  Result := TGeographicMapCellPositionAreaBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGeographicMapCellPositionAreaBase, 'org.allbinary.game.layer.GeographicMapCellPositionAreaBase', @abConstructTGeographicMapCellPositionAreaBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGeographicMapCellPositionAreaBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.GeographicMapCellPositionAreaBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

