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
// package org.allbinary.game.ag.layer.hud.basic
unit HudResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  THudResources = class(TObject)
  public
    RESOURCE_LIFE: string;
    RESOURCE_HEALTH: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: THudResources;
    class function abRead_instance: THudResources; static;
    class property instance: THudResources read abRead_instance;
    procedure InitFields;
        class function getInstance: THudResources; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure THudResources.InitFields;
begin
  Self.RESOURCE_LIFE := '/hud_life_10_by_10.png';
  Self.RESOURCE_HEALTH := '/hud_health_10_by_10.png';
end;
class procedure THudResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := THudResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function THudResources.abRead_instance: THudResources;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function THudResources.getInstance: THudResources;
begin
        Exit(THudResources.instance);
end;
    

constructor THudResources.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTHudResources: TObject;
begin
  Result := THudResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(THudResources, 'org.allbinary.game.ag.layer.hud.basic.HudResources', @abConstructTHudResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}THudResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.ag.layer.hud.basic.HudResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

