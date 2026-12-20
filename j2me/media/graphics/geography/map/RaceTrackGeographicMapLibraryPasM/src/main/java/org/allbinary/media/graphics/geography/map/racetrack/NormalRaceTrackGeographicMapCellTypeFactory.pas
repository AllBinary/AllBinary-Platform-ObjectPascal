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
unit NormalRaceTrackGeographicMapCellTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RaceTrackGeographicMapCellTypeFactory;

type
  {AB:TYPES}
  TNormalRaceTrackGeographicMapCellTypeFactory = class(TRaceTrackGeographicMapCellTypeFactory)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TNormalRaceTrackGeographicMapCellTypeFactory;
    class function abRead_instanceC: TNormalRaceTrackGeographicMapCellTypeFactory; static;
    class property instanceC: TNormalRaceTrackGeographicMapCellTypeFactory read abRead_instanceC;
        class function getInstance: TNormalRaceTrackGeographicMapCellTypeFactory; static;
        constructor Create;
  end;

implementation
uses
  EmptyRaceRaceTrackGeographicMapCellTypeFactory;


{AB:CODE}
class procedure TNormalRaceTrackGeographicMapCellTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TNormalRaceTrackGeographicMapCellTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNormalRaceTrackGeographicMapCellTypeFactory.abRead_instanceC: TNormalRaceTrackGeographicMapCellTypeFactory;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;

    

class function TNormalRaceTrackGeographicMapCellTypeFactory.getInstance: TNormalRaceTrackGeographicMapCellTypeFactory;
begin
        Exit(TNormalRaceTrackGeographicMapCellTypeFactory.instanceC);
end;
    

constructor TNormalRaceTrackGeographicMapCellTypeFactory.Create;
begin
    inherited Create;
        Self.EMPTY_CELL_TYPE := TEmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE;
        Self.EASY_CELL_TYPE := Self.EMPTY_CELL_TYPE;
        Self.FINISH_LINE_ROAD_CELL_TYPE := Self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
end;

function abConstructTNormalRaceTrackGeographicMapCellTypeFactory: TObject;
begin
  Result := TNormalRaceTrackGeographicMapCellTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNormalRaceTrackGeographicMapCellTypeFactory, 'org.allbinary.media.graphics.geography.map.racetrack.NormalRaceTrackGeographicMapCellTypeFactory', @abConstructTNormalRaceTrackGeographicMapCellTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNormalRaceTrackGeographicMapCellTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.NormalRaceTrackGeographicMapCellTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

