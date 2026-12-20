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
// package org.allbinary.game.physics.acceleration
unit GravityUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicVelocityProperties;

type
  {AB:TYPES}
  TGravityUtil = class(TObject)
  public
    GAME_GRAVITY_VELOCITY: Integer;
    MAX_GAME_VELOCITY: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGravityUtil;
    class function abRead_instance: TGravityUtil; static;
    class property instance: TGravityUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGravityUtil; static;
        procedure process(velocityProperties: TBasicVelocityProperties; customGravity: Integer);
  end;

implementation

{AB:CODE}

procedure TGravityUtil.InitFields;
begin
  Self.GAME_GRAVITY_VELOCITY := 1800;
  Self.MAX_GAME_VELOCITY := 18000;
end;
class procedure TGravityUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGravityUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGravityUtil.abRead_instance: TGravityUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGravityUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGravityUtil.getInstance: TGravityUtil;
begin
        Exit(TGravityUtil.instance);
end;
    

procedure TGravityUtil.process(velocityProperties: TBasicVelocityProperties; customGravity: Integer);
begin
        velocityProperties.getVelocityYBasicDecimalP().addint(customGravity);
end;

function abConstructTGravityUtil: TObject;
begin
  Result := TGravityUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGravityUtil, 'org.allbinary.game.physics.acceleration.GravityUtil', @abConstructTGravityUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGravityUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.physics.acceleration.GravityUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

