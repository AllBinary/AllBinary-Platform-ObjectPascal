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
// package org.allbinary.game.terrain
unit BasicTerrainInfo;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Angle;

type
  {AB:TYPES}
  TBasicTerrainInfo = class(TObject)
  public
    angle: TAngle;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_BASIC_TERRAIN_INFO: TBasicTerrainInfo;
    class function abRead_NULL_BASIC_TERRAIN_INFO: TBasicTerrainInfo; static;
    class property NULL_BASIC_TERRAIN_INFO: TBasicTerrainInfo read abRead_NULL_BASIC_TERRAIN_INFO;
    procedure InitFields;
        constructor Create(angle_: TAngle);
        function getAngle: TAngle; virtual;
        procedure setAngle(angle_: TAngle); virtual;
  end;

implementation
uses
  AngleFactory;


{AB:CODE}

procedure TBasicTerrainInfo.InitFields;
begin
  
end;
class procedure TBasicTerrainInfo.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_BASIC_TERRAIN_INFO := TBasicTerrainInfo.Create(TAngleFactory.getInstance().NOT_ANGLE);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicTerrainInfo.abRead_NULL_BASIC_TERRAIN_INFO: TBasicTerrainInfo;
begin
  abInitStatics();
  Result := abValue_NULL_BASIC_TERRAIN_INFO;
end;

    

constructor TBasicTerrainInfo.Create(angle_: TAngle);
begin
    inherited Create;
    InitFields;
        Self.angle := angle_;
end;
    

function TBasicTerrainInfo.getAngle: TAngle;
begin
        Exit(Self.angle);
end;
    

procedure TBasicTerrainInfo.setAngle(angle_: TAngle);
begin
        Self.angle := angle_;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicTerrainInfo, 'org.allbinary.game.terrain.BasicTerrainInfo', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicTerrainInfo.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.terrain.BasicTerrainInfo', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

