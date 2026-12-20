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
// package org.allbinary.thread
unit NullABRunnable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABRunnable;

type
  {AB:TYPES}
  TNullABRunnable = class(TABRunnable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNullABRunnable;
    class function abRead_instance: TNullABRunnable; static;
    class property instance: TNullABRunnable read abRead_instance;
    constructor Create;
        class function getInstance: TNullABRunnable; static;
        function isRunning: Boolean; override;
  end;

implementation

{AB:CODE}
class procedure TNullABRunnable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNullABRunnable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullABRunnable.abRead_instance: TNullABRunnable;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TNullABRunnable.Create;
begin
  inherited Create;
end;
    

class function TNullABRunnable.getInstance: TNullABRunnable;
begin
        Exit(TNullABRunnable.instance);
end;
    

function TNullABRunnable.isRunning: Boolean;
begin
    TJava.MonitorEnter(Self);
    try
        Exit(False);
    finally
    TJava.MonitorExit(Self);
    end;
end;

function abConstructTNullABRunnable: TObject;
begin
  Result := TNullABRunnable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullABRunnable, 'org.allbinary.thread.NullABRunnable', @abConstructTNullABRunnable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullABRunnable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.NullABRunnable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

