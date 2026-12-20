{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.logic.system
unit PlatformAssetManager;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPlatformAssetManager = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPlatformAssetManager;
    class function abRead_instance: TPlatformAssetManager; static;
    class property instance: TPlatformAssetManager read abRead_instance;
    constructor Create;
        class function getInstance: TPlatformAssetManager; static;
        function getResourceAsStream(resource: string): TInputStream; virtual;
  end;

implementation
uses
  ResourceUtil;


{AB:CODE}
class procedure TPlatformAssetManager.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPlatformAssetManager.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlatformAssetManager.abRead_instance: TPlatformAssetManager;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPlatformAssetManager.Create;
begin
  inherited Create;
end;
    

class function TPlatformAssetManager.getInstance: TPlatformAssetManager;
begin
        Exit(TPlatformAssetManager.instance);
end;
    

// throws Exception
function TPlatformAssetManager.getResourceAsStream(resource: string): TInputStream;
var
  resourceUtil_: TResourceUtil;
  inputStream: TInputStream;
begin
        resourceUtil_ := TResourceUtil.getInstance();
        inputStream := resourceUtil_.getResourceAsStream(resource);
        Exit(inputStream);
end;

function abConstructTPlatformAssetManager: TObject;
begin
  Result := TPlatformAssetManager.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlatformAssetManager, 'org.allbinary.logic.system.PlatformAssetManager', @abConstructTPlatformAssetManager);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlatformAssetManager.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.PlatformAssetManager', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

