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
// package org.allbinary.thread
unit BaseImageLoadingProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBaseImageLoadingProcessor = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TBaseImageLoadingProcessor;
    class function abRead_instance: TBaseImageLoadingProcessor; static;
    class property instance: TBaseImageLoadingProcessor read abRead_instance;
    constructor Create;
        class function getInstance: TBaseImageLoadingProcessor; static;
        procedure runTask; virtual;
  end;

implementation

{AB:CODE}
class procedure TBaseImageLoadingProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TBaseImageLoadingProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBaseImageLoadingProcessor.abRead_instance: TBaseImageLoadingProcessor;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TBaseImageLoadingProcessor.Create;
begin
  inherited Create;
end;
    

class function TBaseImageLoadingProcessor.getInstance: TBaseImageLoadingProcessor;
begin
        Exit(TBaseImageLoadingProcessor.instance);
end;
    

procedure TBaseImageLoadingProcessor.runTask;
begin
end;

function abConstructTBaseImageLoadingProcessor: TObject;
begin
  Result := TBaseImageLoadingProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBaseImageLoadingProcessor, 'org.allbinary.thread.BaseImageLoadingProcessor', @abConstructTBaseImageLoadingProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBaseImageLoadingProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.BaseImageLoadingProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

