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
// package org.allbinary.media.graphics.geography.map.topview
unit BasicTopViewGeographicMapStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBasicTopViewGeographicMapStrings = class(TObject)
  public
    DEFAULT: string;
    OTHER: string;
    WALL: string;
    OFF_MAP: string;
    FLOOR: string;
    DOOR: string;
    STAIRS_UP: string;
    STAIRS_DOWN: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TBasicTopViewGeographicMapStrings;
    class function abRead_instance: TBasicTopViewGeographicMapStrings; static;
    class property instance: TBasicTopViewGeographicMapStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TBasicTopViewGeographicMapStrings; static;
  end;

implementation

{AB:CODE}

procedure TBasicTopViewGeographicMapStrings.InitFields;
begin
  Self.DEFAULT := 'Default';
  Self.OTHER := 'Other';
  Self.WALL := 'Wall';
  Self.OFF_MAP := 'OffMap';
  Self.FLOOR := 'Floor';
  Self.DOOR := 'Door';
  Self.STAIRS_UP := 'StairsUp';
  Self.STAIRS_DOWN := 'StairsDown';
end;
class procedure TBasicTopViewGeographicMapStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TBasicTopViewGeographicMapStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicTopViewGeographicMapStrings.abRead_instance: TBasicTopViewGeographicMapStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TBasicTopViewGeographicMapStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TBasicTopViewGeographicMapStrings.getInstance: TBasicTopViewGeographicMapStrings;
begin
        Exit(TBasicTopViewGeographicMapStrings.instance);
end;

function abConstructTBasicTopViewGeographicMapStrings: TObject;
begin
  Result := TBasicTopViewGeographicMapStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicTopViewGeographicMapStrings, 'org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings', @abConstructTBasicTopViewGeographicMapStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicTopViewGeographicMapStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

