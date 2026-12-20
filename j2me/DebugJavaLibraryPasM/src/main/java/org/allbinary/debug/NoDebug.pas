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
// package org.allbinary.debug
unit NoDebug;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DebugInterface;

type
  {AB:TYPES}
  TNoDebug = class(TInterfacedObject, IDebugInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: IDebugInterface;
    class function abRead_SINGLETON: IDebugInterface; static;
    class property SINGLETON: IDebugInterface read abRead_SINGLETON write abValue_SINGLETON;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: IDebugInterface; static;
        procedure start; virtual;
        procedure stop; virtual;
        function getMaxTime: Int64; virtual;
        function getStartTime: Int64; virtual;
        function isRunning: Boolean; virtual;
  end;

implementation

{AB:CODE}
class procedure TNoDebug.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNoDebug.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoDebug.abRead_SINGLETON: IDebugInterface;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


function TNoDebug.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNoDebug.Create;
begin
  inherited Create;
end;
    

class function TNoDebug.getInstance: IDebugInterface;
begin
        Exit(TNoDebug.SINGLETON);
end;
    

procedure TNoDebug.start;
begin
end;
    

procedure TNoDebug.stop;
begin
end;
    

function TNoDebug.getMaxTime: Int64;
begin
        Exit(10000);
end;
    

function TNoDebug.getStartTime: Int64;
begin
        Exit(0);
end;
    

function TNoDebug.isRunning: Boolean;
begin
        Exit(False);
end;

function abConstructTNoDebug: TObject;
begin
  Result := TNoDebug.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoDebug, 'org.allbinary.debug.NoDebug', @abConstructTNoDebug);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoDebug.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.debug.NoDebug', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

