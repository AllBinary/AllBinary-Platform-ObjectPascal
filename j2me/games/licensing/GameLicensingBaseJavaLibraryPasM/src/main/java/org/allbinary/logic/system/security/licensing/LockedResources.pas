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
// package org.allbinary.logic.system.security.licensing
unit LockedResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TLockedResources = class(TObject)
  public
    LOCKED_DEMO_GAME_FEATURE_RESOURCE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLockedResources;
    class function abRead_instance: TLockedResources; static;
    class property instance: TLockedResources read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TLockedResources; static;
  end;

implementation

{AB:CODE}

procedure TLockedResources.InitFields;
begin
  Self.LOCKED_DEMO_GAME_FEATURE_RESOURCE := '/locked_demo_game_feature_64_by_64.png';
end;
class procedure TLockedResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLockedResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLockedResources.abRead_instance: TLockedResources;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLockedResources.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TLockedResources.getInstance: TLockedResources;
begin
        Exit(TLockedResources.instance);
end;

function abConstructTLockedResources: TObject;
begin
  Result := TLockedResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLockedResources, 'org.allbinary.logic.system.security.licensing.LockedResources', @abConstructTLockedResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLockedResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.security.licensing.LockedResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

