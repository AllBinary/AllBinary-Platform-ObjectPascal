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
unit RaceTrackGeographicMapInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GeographicMapInterface, RaceTrackInfo, RaceTrackData;

type
  {AB:TYPES}
  IRaceTrackGeographicMapInterface = interface(IGeographicMapInterface) ['IRaceTrackGeographicMapInterface']
        function getRaceTrackInfo: TRaceTrackInfo;
        procedure setRaceTrackInfo(aRaceTrackInfo: TRaceTrackInfo);
        function getRaceTrackData: TRaceTrackData;
        procedure setRaceTrackData(raceTrackData_: TRaceTrackData);
  end;
  TRaceTrackGeographicMapInterface = IRaceTrackGeographicMapInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

