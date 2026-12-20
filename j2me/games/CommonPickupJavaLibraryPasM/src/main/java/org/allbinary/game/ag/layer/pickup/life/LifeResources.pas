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
// package org.allbinary.game.ag.layer.pickup.life
unit LifeResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TLifeResources = class(TObject)
  public
    RESOURCE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TLifeResources;
    class function abRead_SINGLETON: TLifeResources; static;
    class property SINGLETON: TLifeResources read abRead_SINGLETON;
    procedure InitFields;
        constructor Create;
        class function getInstance: TLifeResources; static;
  end;

implementation

{AB:CODE}

procedure TLifeResources.InitFields;
begin
  Self.RESOURCE := 'life_drop_20_by_20.png';
end;
class procedure TLifeResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TLifeResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLifeResources.abRead_SINGLETON: TLifeResources;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TLifeResources.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TLifeResources.getInstance: TLifeResources;
begin
        Exit(TLifeResources.SINGLETON);
end;

function abConstructTLifeResources: TObject;
begin
  Result := TLifeResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLifeResources, 'org.allbinary.game.ag.layer.pickup.life.LifeResources', @abConstructTLifeResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLifeResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.ag.layer.pickup.life.LifeResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

