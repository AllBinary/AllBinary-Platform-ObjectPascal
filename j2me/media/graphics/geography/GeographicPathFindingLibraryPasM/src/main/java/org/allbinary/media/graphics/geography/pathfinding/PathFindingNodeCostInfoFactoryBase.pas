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
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE: TPathFindingNodeCostInfoFactoryBase;
    class function abRead_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE: TPathFindingNodeCostInfoFactoryBase; static;
    class property NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE: TPathFindingNodeCostInfoFactoryBase read abRead_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE;
    function JavaObject: TObject;
    constructor Create;
        procedure create_(geographicMapInterface: TBasicGeographicMap; comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition; costFromStart: Int64; costToEnd: Int64); virtual;
        function getTotalCost(geographicMapInterface: TBasicGeographicMap; comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition): Int64; virtual;
  end;

implementation

{AB:CODE}
class procedure TPathFindingNodeCostInfoFactoryBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE := TPathFindingNodeCostInfoFactoryBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPathFindingNodeCostInfoFactoryBase.abRead_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE: TPathFindingNodeCostInfoFactoryBase;
begin
  abInitStatics();
  Result := abValue_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE;
end;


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

function abConstructTPathFindingNodeCostInfoFactoryBase: TObject;
begin
  Result := TPathFindingNodeCostInfoFactoryBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPathFindingNodeCostInfoFactoryBase, 'org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase', @abConstructTPathFindingNodeCostInfoFactoryBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPathFindingNodeCostInfoFactoryBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

