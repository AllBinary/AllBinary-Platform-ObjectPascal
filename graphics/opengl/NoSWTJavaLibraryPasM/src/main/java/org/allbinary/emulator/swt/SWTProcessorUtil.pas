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
unit SWTProcessorUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, SWTProcessor;

type
  {AB:TYPES}
  TSWTProcessorUtil = class(TObject)
  public
    swtProcessor: TSWTProcessor;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSWTProcessorUtil;
    class function abRead_instance: TSWTProcessorUtil; static;
    class property instance: TSWTProcessorUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TSWTProcessorUtil; static;
  end;

implementation

{AB:CODE}

procedure TSWTProcessorUtil.InitFields;
begin
  Self.swtProcessor := TSWTProcessor.getInstance();
end;
class procedure TSWTProcessorUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSWTProcessorUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSWTProcessorUtil.abRead_instance: TSWTProcessorUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TSWTProcessorUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TSWTProcessorUtil.getInstance: TSWTProcessorUtil;
begin
        Exit(TSWTProcessorUtil.instance);
end;

function abConstructTSWTProcessorUtil: TObject;
begin
  Result := TSWTProcessorUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSWTProcessorUtil, 'org.allbinary.emulator.swt.SWTProcessorUtil', @abConstructTSWTProcessorUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSWTProcessorUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.emulator.swt.SWTProcessorUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

