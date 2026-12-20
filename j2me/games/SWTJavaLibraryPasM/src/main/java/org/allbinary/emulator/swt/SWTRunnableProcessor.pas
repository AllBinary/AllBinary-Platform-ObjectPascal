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
unit SWTRunnableProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, SwtDisplay, SWTProcessor;

type
  {AB:TYPES}
  TSWTRunnableProcessor = class(TSWTProcessor)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceR: TSWTRunnableProcessor;
    class function abRead_instanceR: TSWTRunnableProcessor; static;
    class property instanceR: TSWTRunnableProcessor read abRead_instanceR;
        class function getInstance: TSWTRunnableProcessor; static;
        constructor Create;
        procedure process(display: TSwtDisplay); overload; override;
  end;

implementation

{AB:CODE}
class procedure TSWTRunnableProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceR := TSWTRunnableProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSWTRunnableProcessor.abRead_instanceR: TSWTRunnableProcessor;
begin
  abInitStatics();
  Result := abValue_instanceR;
end;

    

class function TSWTRunnableProcessor.getInstance: TSWTRunnableProcessor;
begin
        Exit(TSWTRunnableProcessor.instanceR);
end;
    

constructor TSWTRunnableProcessor.Create;
begin
    inherited Create;
end;
    

procedure TSWTRunnableProcessor.process(display: TSwtDisplay);
begin
        Self.runnable.run();
end;

function abConstructTSWTRunnableProcessor: TObject;
begin
  Result := TSWTRunnableProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSWTRunnableProcessor, 'org.allbinary.emulator.swt.SWTRunnableProcessor', @abConstructTSWTRunnableProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSWTRunnableProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.emulator.swt.SWTRunnableProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

