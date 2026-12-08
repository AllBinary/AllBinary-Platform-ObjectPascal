{
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit RTSGameStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TRTSGameStrings = class(TObject)
  public
    DRAG_TO_SPOT: string;
    NOT_YOURS: string;
    NEW_UNIT: string;
    NEW_WAYPOINT: string;
    BUILDING: string;
    UPGRADE: string;
    DOWNGRADE: string;
    NO_MONEY: string;
    SPOT_TAKEN: string;
    BUILDING_COLLISION: string;
    STRUCTURE_TO_CLOSE: string;
    MAP_EDGE: string;
    ROAD_COLLISION: string;
    SELECT_BUILD_SPOT: string;
    BUILD_ON_PATH: string;
    DRAGGABLE: string;
    class var instance: TRTSGameStrings;
    procedure InitFields;
    constructor Create;
        class function getInstance: TRTSGameStrings; static;
  end;

implementation

{AB:CODE}

procedure TRTSGameStrings.InitFields;
begin
  Self.DRAG_TO_SPOT := 'Please Drag';
  Self.NOT_YOURS := 'Not Yours';
  Self.NEW_UNIT := 'New Unit';
  Self.NEW_WAYPOINT := 'New Waypoint';
  Self.BUILDING := 'Building';
  Self.UPGRADE := 'Upgrading';
  Self.DOWNGRADE := 'Downgrading';
  Self.NO_MONEY := 'Not Enough Money';
  Self.SPOT_TAKEN := 'Spot Taken';
  Self.BUILDING_COLLISION := 'Building Collision';
  Self.STRUCTURE_TO_CLOSE := 'Building To Close';
  Self.MAP_EDGE := 'Map Edge';
  Self.ROAD_COLLISION := 'Road Collision';
  Self.SELECT_BUILD_SPOT := 'Select Build Spot';
  Self.BUILD_ON_PATH := 'Not On Path';
  Self.DRAGGABLE := 'Draggable';
end;

constructor TRTSGameStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TRTSGameStrings.getInstance: TRTSGameStrings;
begin
        Exit(TRTSGameStrings.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TRTSGameStrings.instance := TRTSGameStrings.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.RTSGameStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

