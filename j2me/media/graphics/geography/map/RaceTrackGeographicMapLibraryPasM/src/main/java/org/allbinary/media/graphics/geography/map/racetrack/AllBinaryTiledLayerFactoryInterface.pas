// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
unit AllBinaryTiledLayerFactoryInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryTiledLayer, RaceTrackInfo, RaceTrackData;

type
  {AB:TYPES}
  IAllBinaryTiledLayerFactoryInterface = interface(IJavaObject) ['IAllBinaryTiledLayerFactoryInterface']
        function getInstance(raceTrackInfo_: TRaceTrackInfo; raceTrackData_: TRaceTrackData): TAllBinaryTiledLayer;
        function getMiniInstance(raceTrackData_: TRaceTrackData): TAllBinaryTiledLayer;
  end;
  TAllBinaryTiledLayerFactoryInterface = IAllBinaryTiledLayerFactoryInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

