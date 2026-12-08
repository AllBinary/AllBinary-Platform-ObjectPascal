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
    class var instance: TBasicTopViewGeographicMapStrings;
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

constructor TBasicTopViewGeographicMapStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TBasicTopViewGeographicMapStrings.getInstance: TBasicTopViewGeographicMapStrings;
begin
        Exit(TBasicTopViewGeographicMapStrings.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TBasicTopViewGeographicMapStrings.instance := TBasicTopViewGeographicMapStrings.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

