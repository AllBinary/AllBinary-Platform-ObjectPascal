{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
unit CustomMapGeneratorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CustomMapGeneratorBase, RaceTrackGeographicMap, CustomMapGeneratorBaseFactory;

type
  {AB:TYPES}
  TCustomMapGeneratorFactory = class(TCustomMapGeneratorBaseFactory)
  public
    constructor Create;
        function create_(raceTrackGeographicMap_: TRaceTrackGeographicMap): TCustomMapGeneratorBase; override;
  end;

implementation
uses
  CustomMapGenerator;


{AB:CODE}

constructor TCustomMapGeneratorFactory.Create;
begin
  inherited Create;
end;
    

// throws Exception
function TCustomMapGeneratorFactory.create_(raceTrackGeographicMap_: TRaceTrackGeographicMap): TCustomMapGeneratorBase;
begin
        Exit(TCustomMapGenerator.Create(raceTrackGeographicMap_));
end;

function abConstructTCustomMapGeneratorFactory: TObject;
begin
  Result := TCustomMapGeneratorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCustomMapGeneratorFactory, 'org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorFactory', @abConstructTCustomMapGeneratorFactory);
  TJava.ClinitRan;
  {AB:END}

end.

