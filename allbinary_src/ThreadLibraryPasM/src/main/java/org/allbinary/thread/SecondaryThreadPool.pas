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
unit SecondaryThreadPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ThreadPool;

type
  {AB:TYPES}
  // This is mainly for network communications.
  TSecondaryThreadPool = class(TThreadPool)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TThreadPool;
    class function abRead_instance: TThreadPool; static;
    class property instance: TThreadPool read abRead_instance;
        class function getInstance: TThreadPool; static;
        constructor Create(poolName: string; numThreads: Integer; priority: Integer);
        procedure runTask(task: IRunnable); override;
        procedure startTask(task: IRunnable); override;
        procedure completedTask(task: IRunnable); override;
  end;

implementation
uses
  LogUtil, StringMaker, StringUtil;


{AB:CODE}
class procedure TSecondaryThreadPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSecondaryThreadPool.Create('Secondary', 1, TThreadPool.NORMAL_PRIORITY);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSecondaryThreadPool.abRead_instance: TThreadPool;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TSecondaryThreadPool.getInstance: TThreadPool;
begin
        Exit(TSecondaryThreadPool.instance);
end;
    

constructor TSecondaryThreadPool.Create(poolName: string; numThreads: Integer; priority: Integer);
begin
        inherited Create(poolName, numThreads, priority);
end;
    

procedure TSecondaryThreadPool.runTask(task: IRunnable);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(TStringUtil.getInstance().toString(TJava.ToObject(task))).appendlong(Int64(TJava.ToIntegral(TJava.CurrentTimeMillis()))).toString(), TJava.Box(Self), Self.threadPoolStrings.ADD_TASK);
        inherited runTask(task);
    finally
        abT1.Free;
    end;
end;
    

procedure TSecondaryThreadPool.startTask(task: IRunnable);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(Self.threadPoolStrings.START_TASK).append(TStringUtil.getInstance().toString(TJava.ToObject(task))).appendlong(Int64(TJava.ToIntegral(TJava.CurrentTimeMillis()))).toString(), TJava.Box(Self), Self.commonStrings.RUN);
    finally
        abT1.Free;
    end;
end;
    

procedure TSecondaryThreadPool.completedTask(task: IRunnable);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(Self.threadPoolStrings.COMPLETE_TASK).append(TStringUtil.getInstance().toString(TJava.ToObject(task))).appendlong(Int64(TJava.ToIntegral(TJava.CurrentTimeMillis()))).toString(), TJava.Box(Self), Self.commonStrings.RUN);
    finally
        abT1.Free;
    end;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSecondaryThreadPool, 'org.allbinary.thread.SecondaryThreadPool', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSecondaryThreadPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.SecondaryThreadPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

