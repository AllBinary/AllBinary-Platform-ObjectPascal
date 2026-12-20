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
// package org.allbinary
unit ThreedResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TThreedResources = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_threedResources: TThreedResources;
    class function abRead_threedResources: TThreedResources; static;
    class property threedResources: TThreedResources read abRead_threedResources;
    constructor Create;
        class function getThreedResources: TThreedResources; static;
        procedure add; virtual;
  end;

implementation

{AB:CODE}
class procedure TThreedResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_threedResources := TThreedResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TThreedResources.abRead_threedResources: TThreedResources;
begin
  abInitStatics();
  Result := abValue_threedResources;
end;


constructor TThreedResources.Create;
begin
  inherited Create;
end;
    

class function TThreedResources.getThreedResources: TThreedResources;
begin
        Exit(TThreedResources.threedResources);
end;
    

procedure TThreedResources.add;
begin
end;

function abConstructTThreedResources: TObject;
begin
  Result := TThreedResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TThreedResources, 'org.allbinary.ThreedResources', @abConstructTThreedResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TThreedResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.ThreedResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

