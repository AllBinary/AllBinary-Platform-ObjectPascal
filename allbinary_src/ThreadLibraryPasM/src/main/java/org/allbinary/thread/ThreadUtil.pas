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
// package org.allbinary.thread
unit ThreadUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil;

type
  {AB:TYPES}
  TThreadUtil = class(TObject)
  public
    logUtil: TLogUtil;
    JOIN_: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TThreadUtil;
    class function abRead_instance: TThreadUtil; static;
    class property instance: TThreadUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TThreadUtil; static;
        function isRunning(thread: TThread): Boolean; virtual;
        procedure join(thread: TThread); virtual;
  end;

implementation

{AB:CODE}

procedure TThreadUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.JOIN_ := 'join';
end;
class procedure TThreadUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TThreadUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TThreadUtil.abRead_instance: TThreadUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TThreadUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TThreadUtil.getInstance: TThreadUtil;
begin
        Exit(TThreadUtil.instance);
end;
    

function TThreadUtil.isRunning(thread: TThread): Boolean;
begin
        if ((thread) <> (nil)) and (thread.isAlive) then begin
            Exit(True);
        end else begin
            Exit(False);
        end;
end;
    

// throws Exception
procedure TThreadUtil.join(thread: TThread);
begin
        if TThreadUtil.getInstance().isRunning(thread) then begin
            Self.logUtil.putF('Waiting for Thread To Join/End', TJava.Box(Self), Self.JOIN_);
            thread.join;
        end;
end;

function abConstructTThreadUtil: TObject;
begin
  Result := TThreadUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TThreadUtil, 'org.allbinary.thread.ThreadUtil', @abConstructTThreadUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TThreadUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.ThreadUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

