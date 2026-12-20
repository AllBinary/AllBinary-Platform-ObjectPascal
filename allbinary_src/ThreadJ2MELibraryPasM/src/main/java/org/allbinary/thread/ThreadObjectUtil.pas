// Generated Code Do Not Modify
// package org.allbinary.thread
unit ThreadObjectUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PriorityRunnable;

type
  {AB:TYPES}
  TThreadObjectUtil = class(TObject)
  public
    NULL_PRIORITY_RUNNABLE: IPriorityRunnable;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TThreadObjectUtil;
    class function abRead_instance: TThreadObjectUtil; static;
    class property instance: TThreadObjectUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TThreadObjectUtil; static;
        procedure notifyObject(anyType: TObject); virtual;
        procedure waitObject(anyType: TObject); virtual;
        procedure waitObjectFor(anyType: TObject; delay: Int64); virtual;
        procedure processThread(runnable: IRunnable); virtual;
  end;

implementation
uses
  NullPriorityRunnable, TsUtil;


{AB:CODE}

procedure TThreadObjectUtil.InitFields;
begin
  Self.NULL_PRIORITY_RUNNABLE := TNullPriorityRunnable.Create();
end;
class procedure TThreadObjectUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TThreadObjectUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TThreadObjectUtil.abRead_instance: TThreadObjectUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TThreadObjectUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TThreadObjectUtil.getInstance: TThreadObjectUtil;
begin
        Exit(TThreadObjectUtil.instance);
end;
    

procedure TThreadObjectUtil.notifyObject(anyType: TObject);
begin
        TJava.Notify(anyType);
end;
    

// throws Exception
procedure TThreadObjectUtil.waitObject(anyType: TObject);
begin
        TJava.Wait(anyType, 0);
end;
    

// throws Exception
procedure TThreadObjectUtil.waitObjectFor(anyType: TObject; delay: Int64);
begin
        TTsUtil.getInstance().waitFor(TJava.Box(anyType), delay);
end;
    

procedure TThreadObjectUtil.processThread(runnable: IRunnable);
var
  thread: TThread;
begin
        thread := TThread.CreateTarget(runnable);
        thread.start();
end;

function abConstructTThreadObjectUtil: TObject;
begin
  Result := TThreadObjectUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TThreadObjectUtil, 'org.allbinary.thread.ThreadObjectUtil', @abConstructTThreadObjectUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TThreadObjectUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.ThreadObjectUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

