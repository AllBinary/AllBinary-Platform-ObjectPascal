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
// package org.allbinary.game.graphics.hud
unit BasicHudFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBasicHudFactory = class(TObject)
  public
    DIRECTION_EXCEPTION: string;
    VERTICAL: Integer;
    HORIZONTAL: Integer;
    BOTTOMLEFT: Integer;
    BOTTOMRIGHT: Integer;
    TOPLEFT: Integer;
    TOPRIGHT: Integer;
    BOTTOMCENTER: Integer;
    TOPCENTER: Integer;
    ABSOLUTE_: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TBasicHudFactory;
    class function abRead_instance: TBasicHudFactory; static;
    class property instance: TBasicHudFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TBasicHudFactory; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TBasicHudFactory.InitFields;
begin
  Self.DIRECTION_EXCEPTION := 'Only Horizontal Direction is Allowed Currently';
  Self.VERTICAL := 0;
  Self.HORIZONTAL := 1;
  Self.BOTTOMLEFT := 0;
  Self.BOTTOMRIGHT := 1;
  Self.TOPLEFT := 2;
  Self.TOPRIGHT := 3;
  Self.BOTTOMCENTER := 4;
  Self.TOPCENTER := 5;
  Self.ABSOLUTE_ := 6;
end;
class procedure TBasicHudFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TBasicHudFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicHudFactory.abRead_instance: TBasicHudFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TBasicHudFactory.getInstance: TBasicHudFactory;
begin
        Exit(TBasicHudFactory.instance);
end;
    

constructor TBasicHudFactory.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTBasicHudFactory: TObject;
begin
  Result := TBasicHudFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicHudFactory, 'org.allbinary.game.graphics.hud.BasicHudFactory', @abConstructTBasicHudFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicHudFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.graphics.hud.BasicHudFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

