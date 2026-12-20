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
// package org.allbinary.media.graphics.geography.pathfinding
unit PathFindingInfo;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, GeographicPathFinderBase, PathFindingNodeCostInfoFactoryBase, PathFindingNode, PathFindingInfoInterface;

type
  {AB:TYPES}
  TPathFindingInfo = class(TInterfacedObject, IPathFindingInfoInterface)
  public
    pathFinder: TGeographicPathFinderBase;
    startPathFindingNodeList: TBasicArrayList;
    endPathFindingNodeList: TBasicArrayList;
    pathFindingNodeCostInfoFactoryInterface: TPathFindingNodeCostInfoFactoryBase;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PATH_FINDING_INFO: TPathFindingInfo;
    class function abRead_NULL_PATH_FINDING_INFO: TPathFindingInfo; static;
    class property NULL_PATH_FINDING_INFO: TPathFindingInfo read abRead_NULL_PATH_FINDING_INFO;
    procedure InitFields;
    function JavaObject: TObject;
        constructor Create(pathFindingNodeCostInfoFactoryInterface: TPathFindingNodeCostInfoFactoryBase; startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList);
        function getStartPathFindingNodeList: TBasicArrayList; virtual;
        function getEndPathFindingNodeList: TBasicArrayList; virtual;
        function getPathFinder: TGeographicPathFinderBase; virtual;
        procedure addStartPathFindingNode(startPathFindingNode: TPathFindingNode); virtual;
        procedure addEndPathFindingNode(endPathFindingNode: TPathFindingNode); virtual;
        procedure setPathFinder(pathFinder: TGeographicPathFinderBase); virtual;
        function getPathFindingNodeCostInfoFactoryInterface: TPathFindingNodeCostInfoFactoryBase; virtual;
  end;

implementation
uses
  BasicArrayListUtil;


{AB:CODE}

procedure TPathFindingInfo.InitFields;
begin
  Self.pathFinder := TGeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE;
  
  
  
end;
class procedure TPathFindingInfo.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PATH_FINDING_INFO := TPathFindingInfo.Create(TPathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, TBasicArrayListUtil.getInstance().getImmutableInstance(), TBasicArrayListUtil.getInstance().getImmutableInstance());
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPathFindingInfo.abRead_NULL_PATH_FINDING_INFO: TPathFindingInfo;
begin
  abInitStatics();
  Result := abValue_NULL_PATH_FINDING_INFO;
end;


function TPathFindingInfo.JavaObject: TObject;
begin
  Result := Self;
end;
    

constructor TPathFindingInfo.Create(pathFindingNodeCostInfoFactoryInterface: TPathFindingNodeCostInfoFactoryBase; startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList);
begin
    inherited Create;
    InitFields;
        Self.pathFindingNodeCostInfoFactoryInterface := pathFindingNodeCostInfoFactoryInterface;
        Self.startPathFindingNodeList := startPathFindingNodeList;
        Self.endPathFindingNodeList := endPathFindingNodeList;
end;
    

function TPathFindingInfo.getStartPathFindingNodeList: TBasicArrayList;
begin
        Exit(Self.startPathFindingNodeList);
end;
    

function TPathFindingInfo.getEndPathFindingNodeList: TBasicArrayList;
begin
        Exit(Self.endPathFindingNodeList);
end;
    

function TPathFindingInfo.getPathFinder: TGeographicPathFinderBase;
begin
        Exit(Self.pathFinder);
end;
    

procedure TPathFindingInfo.addStartPathFindingNode(startPathFindingNode: TPathFindingNode);
begin
        Self.startPathFindingNodeList.add(TJava.Box(startPathFindingNode));
end;
    

procedure TPathFindingInfo.addEndPathFindingNode(endPathFindingNode: TPathFindingNode);
begin
        Self.endPathFindingNodeList.add(TJava.Box(endPathFindingNode));
end;
    

procedure TPathFindingInfo.setPathFinder(pathFinder: TGeographicPathFinderBase);
begin
        Self.pathFinder := pathFinder;
end;
    

function TPathFindingInfo.getPathFindingNodeCostInfoFactoryInterface: TPathFindingNodeCostInfoFactoryBase;
begin
        Exit(Self.pathFindingNodeCostInfoFactoryInterface);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPathFindingInfo, 'org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPathFindingInfo.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

