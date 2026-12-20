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
// package org.allbinary.game.gd.resource
unit GDResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGDResources = class(TObject)
  public
    resourceStringArray: TArray<string>;
    currentLayoutRequiredTotal: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGDResources;
    class function abRead_instance: TGDResources; static;
    class property instance: TGDResources read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGDResources; static;
  end;

implementation

{AB:CODE}

procedure TGDResources.InitFields;
begin
  Self.resourceStringArray := nil;
  
end;
class procedure TGDResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGDResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGDResources.abRead_instance: TGDResources;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGDResources.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGDResources.getInstance: TGDResources;
begin
        Exit(TGDResources.instance);
end;

function abConstructTGDResources: TObject;
begin
  Result := TGDResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGDResources, 'org.allbinary.game.gd.resource.GDResources', @abConstructTGDResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGDResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.gd.resource.GDResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

