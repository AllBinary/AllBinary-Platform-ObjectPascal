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
unit RaceTrackInfo;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicColor, RaceTrackFrictionProperties;

type
  {AB:TYPES}
  TRaceTrackInfo = class(TObject)
  public
    id: Integer;
    name: string;
    raceTrackFrictionProperties: TRaceTrackFrictionProperties;
    foregroundBasicColor: TBasicColor;
    backgroundBasicColor: TBasicColor;
    qualifyTime: Integer;
    worstContinuePosition: Integer;
    totalLaps: Integer;
    procedure InitFields;
        constructor Create(id: Integer; name: string; raceTrackFrictionProperties_: TRaceTrackFrictionProperties; foregroundBasicColor: TBasicColor; backgroundBasicColor: TBasicColor; qualifyTime: Integer; worstContinuePosition: Integer; totalLaps: Integer);
        function getId: Integer; virtual;
        procedure setId(id: Integer);
        function getName: string; virtual;
        procedure setName(name: string); virtual;
        function getQualifyTime: Integer; virtual;
        procedure setQualifyTime(qualifyTime: Integer); virtual;
        function getWorstContinuePosition: Integer; virtual;
        procedure setWorstContinuePosition(worstContinuePosition: Integer); virtual;
        function getTotalLaps: Integer; virtual;
        procedure setTotalLaps(totalLaps: Integer); virtual;
        function getForegroundBasicColor: TBasicColor; virtual;
        procedure setForegroundBasicColor(foregroundBasicColor: TBasicColor); virtual;
        function getBackgroundBasicColor: TBasicColor; virtual;
        procedure setBackgroundBasicColor(backgroundBasicColor: TBasicColor); virtual;
        function getRaceTrackFrictionProperties: TRaceTrackFrictionProperties; virtual;
        procedure setRaceTrackFrictionProperties(raceTrackFrictionProperties_: TRaceTrackFrictionProperties); virtual;
  end;

implementation

{AB:CODE}

procedure TRaceTrackInfo.InitFields;
begin
  
  
  
  
  
  
  
  
end;
    

constructor TRaceTrackInfo.Create(id: Integer; name: string; raceTrackFrictionProperties_: TRaceTrackFrictionProperties; foregroundBasicColor: TBasicColor; backgroundBasicColor: TBasicColor; qualifyTime: Integer; worstContinuePosition: Integer; totalLaps: Integer);
begin
    inherited Create;
    InitFields;
        Self.id := id;
        Self.name := name;
        Self.raceTrackFrictionProperties := raceTrackFrictionProperties_;
        Self.backgroundBasicColor := backgroundBasicColor;
        Self.foregroundBasicColor := foregroundBasicColor;
        Self.qualifyTime := qualifyTime;
        Self.worstContinuePosition := worstContinuePosition;
        Self.totalLaps := totalLaps;
end;
    

function TRaceTrackInfo.getId: Integer;
begin
        Exit(Self.id);
end;
    

procedure TRaceTrackInfo.setId(id: Integer);
begin
        Self.id := id;
end;
    

function TRaceTrackInfo.getName: string;
begin
        Exit(Self.name);
end;
    

procedure TRaceTrackInfo.setName(name: string);
begin
        Self.name := name;
end;
    

function TRaceTrackInfo.getQualifyTime: Integer;
begin
        Exit(Self.qualifyTime);
end;
    

procedure TRaceTrackInfo.setQualifyTime(qualifyTime: Integer);
begin
        Self.qualifyTime := qualifyTime;
end;
    

function TRaceTrackInfo.getWorstContinuePosition: Integer;
begin
        Exit(Self.worstContinuePosition);
end;
    

procedure TRaceTrackInfo.setWorstContinuePosition(worstContinuePosition: Integer);
begin
        Self.worstContinuePosition := worstContinuePosition;
end;
    

function TRaceTrackInfo.getTotalLaps: Integer;
begin
        Exit(Self.totalLaps);
end;
    

procedure TRaceTrackInfo.setTotalLaps(totalLaps: Integer);
begin
        Self.totalLaps := totalLaps;
end;
    

function TRaceTrackInfo.getForegroundBasicColor: TBasicColor;
begin
        Exit(Self.foregroundBasicColor);
end;
    

procedure TRaceTrackInfo.setForegroundBasicColor(foregroundBasicColor: TBasicColor);
begin
        Self.foregroundBasicColor := foregroundBasicColor;
end;
    

function TRaceTrackInfo.getBackgroundBasicColor: TBasicColor;
begin
        Exit(Self.backgroundBasicColor);
end;
    

procedure TRaceTrackInfo.setBackgroundBasicColor(backgroundBasicColor: TBasicColor);
begin
        Self.backgroundBasicColor := backgroundBasicColor;
end;
    

function TRaceTrackInfo.getRaceTrackFrictionProperties: TRaceTrackFrictionProperties;
begin
        Exit(Self.raceTrackFrictionProperties);
end;
    

procedure TRaceTrackInfo.setRaceTrackFrictionProperties(raceTrackFrictionProperties_: TRaceTrackFrictionProperties);
begin
        Self.raceTrackFrictionProperties := raceTrackFrictionProperties_;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRaceTrackInfo, 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo', nil);
  TJava.ClinitRan;
  {AB:END}

end.

