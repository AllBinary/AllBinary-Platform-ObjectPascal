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
// package org.allbinary.emulator.swt
unit SWTProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, SwtDisplay;

type
  {AB:TYPES}
  TSWTProcessor = class(TObject)
  public
    runnable: IRunnable;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSWTProcessor;
    class function abRead_instance: TSWTProcessor; static;
    class property instance: TSWTProcessor read abRead_instance;
    procedure InitFields;
        class function getInstance: TSWTProcessor; static;
        constructor Create;
        procedure process(display: TSwtDisplay); virtual;
  end;

implementation
uses
  NullRunnable;


{AB:CODE}

procedure TSWTProcessor.InitFields;
begin
  Self.runnable := TNullRunnable.getInstance();
end;
class procedure TSWTProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSWTProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSWTProcessor.abRead_instance: TSWTProcessor;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TSWTProcessor.getInstance: TSWTProcessor;
begin
        Exit(TSWTProcessor.instance);
end;
    

constructor TSWTProcessor.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TSWTProcessor.process(display: TSwtDisplay);
begin
        display.sleep();
end;

function abConstructTSWTProcessor: TObject;
begin
  Result := TSWTProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSWTProcessor, 'org.allbinary.emulator.swt.SWTProcessor', @abConstructTSWTProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSWTProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.emulator.swt.SWTProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

