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
unit RaceTrackRoadsGeographicMapCellHistoryFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GeographicMapCellHistory;

type
  {AB:TYPES}
  TRaceTrackRoadsGeographicMapCellHistoryFactory = class(TObject)
  public
    class var geographicMapCellHistory: TGeographicMapCellHistory;
        constructor Create;
        class function getInstance: TGeographicMapCellHistory; static;
  end;

implementation

{AB:CODE}
    

constructor TRaceTrackRoadsGeographicMapCellHistoryFactory.Create;
begin
    inherited Create;
end;
    

class function TRaceTrackRoadsGeographicMapCellHistoryFactory.getInstance: TGeographicMapCellHistory;
begin
        Exit(TRaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory);
end;

function abConstructTRaceTrackRoadsGeographicMapCellHistoryFactory: TObject;
begin
  Result := TRaceTrackRoadsGeographicMapCellHistoryFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRaceTrackRoadsGeographicMapCellHistoryFactory, 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory', @abConstructTRaceTrackRoadsGeographicMapCellHistoryFactory);
  try
  TRaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory := TGeographicMapCellHistory.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

