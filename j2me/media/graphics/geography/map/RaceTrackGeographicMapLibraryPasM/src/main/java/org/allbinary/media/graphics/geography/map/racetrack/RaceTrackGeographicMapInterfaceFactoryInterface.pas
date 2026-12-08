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
unit RaceTrackGeographicMapInterfaceFactoryInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RaceTrackGeographicMap;

type
  {AB:TYPES}
  IRaceTrackGeographicMapInterfaceFactoryInterface = interface(IJavaObject) ['IRaceTrackGeographicMapInterfaceFactoryInterface']
        function getLevelInstance(id: Integer): TRaceTrackGeographicMap;
        function getTrackInstance(id: Integer): TRaceTrackGeographicMap;
  end;
  TRaceTrackGeographicMapInterfaceFactoryInterface = IRaceTrackGeographicMapInterfaceFactoryInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

