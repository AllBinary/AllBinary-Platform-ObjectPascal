{
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.logic
unit ABSystemWrapper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TABSystemWrapper = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TABSystemWrapper;
    class function abRead_instance: TABSystemWrapper; static;
    class property instance: TABSystemWrapper read abRead_instance;
    constructor Create;
        class function getInstance: TABSystemWrapper; static;
        procedure arraycopy(src: TObject; srcPos: Integer; dest: TObject; destPos: Integer; length: Integer); virtual;
        function currentTimeMillis: Int64; virtual;
  end;

implementation
uses
  JsType;


{AB:CODE}
class procedure TABSystemWrapper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TABSystemWrapper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TABSystemWrapper.abRead_instance: TABSystemWrapper;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TABSystemWrapper.Create;
begin
  inherited Create;
end;
    

class function TABSystemWrapper.getInstance: TABSystemWrapper;
begin
        Exit(TABSystemWrapper.instance);
end;
    

procedure TABSystemWrapper.arraycopy(src: TObject; srcPos: Integer; dest: TObject; destPos: Integer; length: Integer);
begin
        TJava.ArrayCopy(src, srcPos, dest, destPos, length);
end;
    

function TABSystemWrapper.currentTimeMillis: Int64;
begin
        Exit(TJava.CurrentTimeMillis());
end;

function abConstructTABSystemWrapper: TObject;
begin
  Result := TABSystemWrapper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TABSystemWrapper, 'org.allbinary.logic.ABSystemWrapper', @abConstructTABSystemWrapper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TABSystemWrapper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.ABSystemWrapper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

