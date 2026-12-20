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
unit EmptyRaceRaceTrackGeographicMapCellTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RaceTrackGeographicMapCellTypeFactory;

type
  {AB:TYPES}
  TEmptyRaceRaceTrackGeographicMapCellTypeFactory = class(TRaceTrackGeographicMapCellTypeFactory)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TEmptyRaceRaceTrackGeographicMapCellTypeFactory;
    class function abRead_instanceC: TEmptyRaceRaceTrackGeographicMapCellTypeFactory; static;
    class property instanceC: TEmptyRaceRaceTrackGeographicMapCellTypeFactory read abRead_instanceC;
        class function getInstance: TEmptyRaceRaceTrackGeographicMapCellTypeFactory; static;
        constructor Create;
  end;

implementation
uses
  RaceTrackGeographicMapCellType, CommonStrings, PathFindingNodeCostInfoData;


{AB:CODE}
class procedure TEmptyRaceRaceTrackGeographicMapCellTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TEmptyRaceRaceTrackGeographicMapCellTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TEmptyRaceRaceTrackGeographicMapCellTypeFactory.abRead_instanceC: TEmptyRaceRaceTrackGeographicMapCellTypeFactory;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;

    

class function TEmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance: TEmptyRaceRaceTrackGeographicMapCellTypeFactory;
begin
        Exit(TEmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC);
end;
    

constructor TEmptyRaceRaceTrackGeographicMapCellTypeFactory.Create;
var
  commonStrings_: TCommonStrings;
begin
    inherited Create;
        commonStrings_ := TCommonStrings.getInstance();
        Self.EMPTY_CELL_TYPE := TRaceTrackGeographicMapCellType.Create(commonStrings_.EMPTY, 0, TPathFindingNodeCostInfoData.getInstance().MAX_NODE_COST, 1);
        Self.EASY_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Easy', 19, 1, 0);
        Self.FINISH_LINE_ROAD_CELL_TYPE := Self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
end;

function abConstructTEmptyRaceRaceTrackGeographicMapCellTypeFactory: TObject;
begin
  Result := TEmptyRaceRaceTrackGeographicMapCellTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TEmptyRaceRaceTrackGeographicMapCellTypeFactory, 'org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory', @abConstructTEmptyRaceRaceTrackGeographicMapCellTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TEmptyRaceRaceTrackGeographicMapCellTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

