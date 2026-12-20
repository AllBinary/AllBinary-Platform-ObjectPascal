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
unit CloseLoopRaceTrackGeographicMapCellTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RaceTrackGeographicMapCellTypeFactory;

type
  {AB:TYPES}
  TCloseLoopRaceTrackGeographicMapCellTypeFactory = class(TRaceTrackGeographicMapCellTypeFactory)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TCloseLoopRaceTrackGeographicMapCellTypeFactory;
    class function abRead_instanceC: TCloseLoopRaceTrackGeographicMapCellTypeFactory; static;
    class property instanceC: TCloseLoopRaceTrackGeographicMapCellTypeFactory read abRead_instanceC;
        class function getInstance: TCloseLoopRaceTrackGeographicMapCellTypeFactory; static;
        constructor Create;
  end;

implementation
uses
  EmptyRaceRaceTrackGeographicMapCellTypeFactory;


{AB:CODE}
class procedure TCloseLoopRaceTrackGeographicMapCellTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TCloseLoopRaceTrackGeographicMapCellTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCloseLoopRaceTrackGeographicMapCellTypeFactory.abRead_instanceC: TCloseLoopRaceTrackGeographicMapCellTypeFactory;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;

    

class function TCloseLoopRaceTrackGeographicMapCellTypeFactory.getInstance: TCloseLoopRaceTrackGeographicMapCellTypeFactory;
begin
        Exit(TCloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC);
end;
    

constructor TCloseLoopRaceTrackGeographicMapCellTypeFactory.Create;
begin
    inherited Create;
        Self.EMPTY_CELL_TYPE := TEmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE;
        Self.EASY_CELL_TYPE := Self.EMPTY_CELL_TYPE;
        Self.FINISH_LINE_ROAD_CELL_TYPE := Self.START_LINE_ROAD_CELL_TYPE;
end;

function abConstructTCloseLoopRaceTrackGeographicMapCellTypeFactory: TObject;
begin
  Result := TCloseLoopRaceTrackGeographicMapCellTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCloseLoopRaceTrackGeographicMapCellTypeFactory, 'org.allbinary.media.graphics.geography.map.racetrack.CloseLoopRaceTrackGeographicMapCellTypeFactory', @abConstructTCloseLoopRaceTrackGeographicMapCellTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCloseLoopRaceTrackGeographicMapCellTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.CloseLoopRaceTrackGeographicMapCellTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

