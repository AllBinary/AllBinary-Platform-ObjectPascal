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
// package org.allbinary.game.ag.layer.pickup.health
unit HealthResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  THealthResources = class(TObject)
  public
    RESOURCE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: THealthResources;
    class function abRead_SINGLETON: THealthResources; static;
    class property SINGLETON: THealthResources read abRead_SINGLETON;
    procedure InitFields;
        constructor Create;
        class function getInstance: THealthResources; static;
  end;

implementation

{AB:CODE}

procedure THealthResources.InitFields;
begin
  Self.RESOURCE := 'health_drop_20_by_20.png';
end;
class procedure THealthResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := THealthResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function THealthResources.abRead_SINGLETON: THealthResources;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor THealthResources.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function THealthResources.getInstance: THealthResources;
begin
        Exit(THealthResources.SINGLETON);
end;

function abConstructTHealthResources: TObject;
begin
  Result := THealthResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(THealthResources, 'org.allbinary.game.ag.layer.pickup.health.HealthResources', @abConstructTHealthResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}THealthResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.ag.layer.pickup.health.HealthResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

