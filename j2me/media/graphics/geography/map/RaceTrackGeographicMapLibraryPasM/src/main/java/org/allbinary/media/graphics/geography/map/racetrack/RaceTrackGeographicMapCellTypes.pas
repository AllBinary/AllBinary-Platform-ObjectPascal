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
unit RaceTrackGeographicMapCellTypes;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RaceTrackGeographicMapCellType;

type
  {AB:TYPES}
  TRaceTrackGeographicMapCellTypes = class(TObject)
  public
    BOTTOM_LEFT_TURN_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    TOP_LEFT_TURN_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    TOP_RIGHT_TURN_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    VERTICAL_STRAIGHT_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    START_LINE_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    DEFAULT_FINISH_LINE_ROAD_CELL_TYPE: TRaceTrackGeographicMapCellType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRaceTrackGeographicMapCellTypes;
    class function abRead_instance: TRaceTrackGeographicMapCellTypes; static;
    class property instance: TRaceTrackGeographicMapCellTypes read abRead_instance;
    procedure InitFields;
        class function getInstance: TRaceTrackGeographicMapCellTypes; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TRaceTrackGeographicMapCellTypes.InitFields;
begin
  
  
  
  
  
  
  
  
end;
class procedure TRaceTrackGeographicMapCellTypes.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRaceTrackGeographicMapCellTypes.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRaceTrackGeographicMapCellTypes.abRead_instance: TRaceTrackGeographicMapCellTypes;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TRaceTrackGeographicMapCellTypes.getInstance: TRaceTrackGeographicMapCellTypes;
begin
        Exit(TRaceTrackGeographicMapCellTypes.instance);
end;
    

constructor TRaceTrackGeographicMapCellTypes.Create;
begin
    inherited Create;
    InitFields;
        Self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Bottom Left Turn', 1, 1, 0);
        Self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Bottom Right Turn', 2, 1, 0);
        Self.TOP_LEFT_TURN_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Top Left Turn', 3, 1, 0);
        Self.TOP_RIGHT_TURN_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Top Right Turne', 4, 1, 0);
        Self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Horizontal Straight', 5, 1, 0);
        Self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Vertical Straight', 6, 1, 0);
        Self.START_LINE_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Start Line', 7, 1, 0);
        Self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE := TRaceTrackGeographicMapCellType.Create('Finish Line', 8, 1, 0);
end;

function abConstructTRaceTrackGeographicMapCellTypes: TObject;
begin
  Result := TRaceTrackGeographicMapCellTypes.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRaceTrackGeographicMapCellTypes, 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes', @abConstructTRaceTrackGeographicMapCellTypes);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRaceTrackGeographicMapCellTypes.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

