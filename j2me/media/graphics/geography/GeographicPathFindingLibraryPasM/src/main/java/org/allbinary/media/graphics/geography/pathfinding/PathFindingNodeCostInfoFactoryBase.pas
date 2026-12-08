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
// package org.allbinary.media.graphics.geography.pathfinding
unit PathFindingNodeCostInfoFactoryBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicGeographicMap, GeographicMapCellPosition, PathFindingNodeCostInfoFactoryBaseInterface;

type
  {AB:TYPES}
  TPathFindingNodeCostInfoFactoryBase = class(TInterfacedObject, IPathFindingNodeCostInfoFactoryBaseInterface)
  public
    class var NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE: TPathFindingNodeCostInfoFactoryBase;
    function JavaObject: TObject;
    constructor Create;
        procedure create_(geographicMapInterface: TBasicGeographicMap; comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition; costFromStart: Int64; costToEnd: Int64); virtual;
        function getTotalCost(geographicMapInterface: TBasicGeographicMap; comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition): Int64; virtual;
  end;

implementation

{AB:CODE}

function TPathFindingNodeCostInfoFactoryBase.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TPathFindingNodeCostInfoFactoryBase.Create;
begin
  inherited Create;
end;
    

// throws Exception
procedure TPathFindingNodeCostInfoFactoryBase.create_(geographicMapInterface: TBasicGeographicMap; comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition; costFromStart: Int64; costToEnd: Int64);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TPathFindingNodeCostInfoFactoryBase.getTotalCost(geographicMapInterface: TBasicGeographicMap; comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition): Int64;
begin
        raise SysUtils.Exception.Create('');
end;

initialization
  {AB:INITIALIZATION}
  try
  TPathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE := TPathFindingNodeCostInfoFactoryBase.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

