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
unit MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RaceTrackGeographicMapInterfaceFactoryInterface;

type
  {AB:TYPES}
  IMultiLevelRaceTrackGeographicMapInterfaceFactoryInterface = interface(IRaceTrackGeographicMapInterfaceFactoryInterface) ['IMultiLevelRaceTrackGeographicMapInterfaceFactoryInterface']
        function getFirstWaveWithTrack(track: Integer): Integer;
        function getTotalTracks: Integer;
        function getTotalLevels: Integer;
  end;
  TMultiLevelRaceTrackGeographicMapInterfaceFactoryInterface = IMultiLevelRaceTrackGeographicMapInterfaceFactoryInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

