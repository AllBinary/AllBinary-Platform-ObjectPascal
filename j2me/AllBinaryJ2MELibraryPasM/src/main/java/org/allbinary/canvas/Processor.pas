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
// package org.allbinary.canvas
unit Processor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TProcessor = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TProcessor;
    class function abRead_SINGLETON: TProcessor; static;
    class property SINGLETON: TProcessor read abRead_SINGLETON;
    constructor Create;
        class function getInstance: TProcessor; static;
        procedure process; virtual;
        procedure processt(timeDelta: Int64); virtual;
  end;

implementation

{AB:CODE}
class procedure TProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TProcessor.abRead_SINGLETON: TProcessor;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TProcessor.Create;
begin
  inherited Create;
end;
    

class function TProcessor.getInstance: TProcessor;
begin
        Exit(TProcessor.SINGLETON);
end;
    

// throws Exception
procedure TProcessor.process;
begin
end;
    

// throws Exception
procedure TProcessor.processt(timeDelta: Int64);
begin
end;

function abConstructTProcessor: TObject;
begin
  Result := TProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TProcessor, 'org.allbinary.canvas.Processor', @abConstructTProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.canvas.Processor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

