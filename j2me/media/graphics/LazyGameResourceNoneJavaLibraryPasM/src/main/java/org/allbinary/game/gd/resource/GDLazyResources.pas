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
unit GDLazyResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGDLazyResources = class(TObject)
  public
    imageResourceWidthArray: TArray<Integer>;
    imageResourceHeightArray: TArray<Integer>;
    requiredResourcesBeforeLoadingArray: TArray<string>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGDLazyResources;
    class function abRead_instance: TGDLazyResources; static;
    class property instance: TGDLazyResources read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGDLazyResources; static;
  end;

implementation

{AB:CODE}

procedure TGDLazyResources.InitFields;
begin
  Self.imageResourceWidthArray := nil;
  Self.imageResourceHeightArray := nil;
  Self.requiredResourcesBeforeLoadingArray := nil;
end;
class procedure TGDLazyResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGDLazyResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGDLazyResources.abRead_instance: TGDLazyResources;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGDLazyResources.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGDLazyResources.getInstance: TGDLazyResources;
begin
        Exit(TGDLazyResources.instance);
end;

function abConstructTGDLazyResources: TObject;
begin
  Result := TGDLazyResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGDLazyResources, 'org.allbinary.game.gd.resource.GDLazyResources', @abConstructTGDLazyResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGDLazyResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.gd.resource.GDLazyResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

