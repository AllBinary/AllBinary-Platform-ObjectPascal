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
unit ThreadPoolStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TThreadPoolStrings = class(TObject)
  public
    ADD_TASK: string;
    START_TASK: string;
    COMPLETE_TASK: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TThreadPoolStrings;
    class function abRead_instance: TThreadPoolStrings; static;
    class property instance: TThreadPoolStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TThreadPoolStrings; static;
  end;

implementation

{AB:CODE}

procedure TThreadPoolStrings.InitFields;
begin
  Self.ADD_TASK := 'addTask';
  Self.START_TASK := 'Started Task: ';
  Self.COMPLETE_TASK := 'Completed Task: ';
end;
class procedure TThreadPoolStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TThreadPoolStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TThreadPoolStrings.abRead_instance: TThreadPoolStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TThreadPoolStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TThreadPoolStrings.getInstance: TThreadPoolStrings;
begin
        Exit(TThreadPoolStrings.instance);
end;

function abConstructTThreadPoolStrings: TObject;
begin
  Result := TThreadPoolStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TThreadPoolStrings, 'org.allbinary.thread.ThreadPoolStrings', @abConstructTThreadPoolStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TThreadPoolStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.ThreadPoolStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

