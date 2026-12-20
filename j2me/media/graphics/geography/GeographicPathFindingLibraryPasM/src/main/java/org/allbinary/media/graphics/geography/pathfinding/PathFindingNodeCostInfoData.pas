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
unit PathFindingNodeCostInfoData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPathFindingNodeCostInfoData = class(TObject)
  public
    MAX_TOTAL_COST: Integer;
    MAX_NODE_COST: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPathFindingNodeCostInfoData;
    class function abRead_instance: TPathFindingNodeCostInfoData; static;
    class property instance: TPathFindingNodeCostInfoData read abRead_instance;
    procedure InitFields;
        class function getInstance: TPathFindingNodeCostInfoData; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TPathFindingNodeCostInfoData.InitFields;
begin
  Self.MAX_TOTAL_COST := High(Integer);
  Self.MAX_NODE_COST := (High(Integer)) div (10000);
end;
class procedure TPathFindingNodeCostInfoData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPathFindingNodeCostInfoData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPathFindingNodeCostInfoData.abRead_instance: TPathFindingNodeCostInfoData;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TPathFindingNodeCostInfoData.getInstance: TPathFindingNodeCostInfoData;
begin
        Exit(TPathFindingNodeCostInfoData.instance);
end;
    

constructor TPathFindingNodeCostInfoData.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTPathFindingNodeCostInfoData: TObject;
begin
  Result := TPathFindingNodeCostInfoData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPathFindingNodeCostInfoData, 'org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData', @abConstructTPathFindingNodeCostInfoData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPathFindingNodeCostInfoData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

