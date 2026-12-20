{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.platform
unit ThreedObjResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABHashtable;

type
  {AB:TYPES}
  TThreedObjResources = class(TObject)
  public
    hashtable: TABHashtable<TObject, TObject>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TThreedObjResources;
    class function abRead_instance: TThreedObjResources; static;
    class property instance: TThreedObjResources read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TThreedObjResources; static;
        function get(resourceName: string): string; virtual;
  end;

implementation
uses
  StdUtil;


{AB:CODE}

procedure TThreedObjResources.InitFields;
begin
  Self.hashtable := TStdUtil.getInstance().createHashtable();
end;
class procedure TThreedObjResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TThreedObjResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TThreedObjResources.abRead_instance: TThreedObjResources;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TThreedObjResources.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TThreedObjResources.getInstance: TThreedObjResources;
begin
        Exit(TThreedObjResources.instance);
end;
    

function TThreedObjResources.get(resourceName: string): string;
var
  resourceName2: string;
begin
        resourceName2 := TJava.UnboxString(TJava.ToObject(Self.hashtable.get(TJava.Box(resourceName))));
        if (resourceName2) <> ('') then begin
            Exit(resourceName2);
        end;
        Exit(resourceName);
end;

function abConstructTThreedObjResources: TObject;
begin
  Result := TThreedObjResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TThreedObjResources, 'org.platform.ThreedObjResources', @abConstructTThreedObjResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TThreedObjResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.ThreedObjResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

