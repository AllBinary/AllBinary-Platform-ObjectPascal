{

  AllBinary Open License Version 1
  Copyright (c) 2006 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
}
// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
unit PathFindingNodeCostInfoFactoryInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GeographicMapCellPosition, PathFindingNodeCostInfo, PathFindingNodeCostInfoFactoryBaseInterface;

type
  {AB:TYPES}
  IPathFindingNodeCostInfoFactoryInterface = interface(IPathFindingNodeCostInfoFactoryBaseInterface) ['IPathFindingNodeCostInfoFactoryInterface']
        function getInstance(comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition; costFromStart: Int64; costToEnd: Int64): TPathFindingNodeCostInfo; overload;
        function getInstance(comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition): TPathFindingNodeCostInfo; overload;
        function getTotalCost(comingFromGeographicMapCellPosition: TGeographicMapCellPosition; geographicMapCellPosition_: TGeographicMapCellPosition): Int64;
  end;
  TPathFindingNodeCostInfoFactoryInterface = IPathFindingNodeCostInfoFactoryInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

