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
unit PrimaryThreadPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ThreadPool;

type
  {AB:TYPES}
  TPrimaryThreadPool = class(TThreadPool)
  public
    class var THREAD_POOL: TThreadPool;
        class function getInstance: TThreadPool; static;
        constructor Create(poolName: string; numThreads: Integer; priority: Integer);
        procedure runTask(task: IRunnable); override;
        procedure startTask(task: IRunnable); override;
        procedure completedTask(task: IRunnable); override;
  end;

implementation
uses
  StringMaker, StringUtil;


{AB:CODE}
    

class function TPrimaryThreadPool.getInstance: TThreadPool;
begin
        Exit(TPrimaryThreadPool.THREAD_POOL);
end;
    

constructor TPrimaryThreadPool.Create(poolName: string; numThreads: Integer; priority: Integer);
begin
        inherited Create(poolName, numThreads, priority);
end;
    

procedure TPrimaryThreadPool.runTask(task: IRunnable);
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
    

procedure TPrimaryThreadPool.startTask(task: IRunnable);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(Self.threadPoolStrings.START_TASK).append(TStringUtil.getInstance().toString(TJava.ToObject(task))).toString(), TJava.Box(Self), Self.commonStrings.RUN);
    finally
        abT1.Free;
    end;
end;
    

procedure TPrimaryThreadPool.completedTask(task: IRunnable);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(Self.threadPoolStrings.COMPLETE_TASK).append(TStringUtil.getInstance().toString(TJava.ToObject(task))).toString(), TJava.Box(Self), Self.commonStrings.RUN);
    finally
        abT1.Free;
    end;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPrimaryThreadPool, 'org.allbinary.thread.PrimaryThreadPool', nil);
  try
  TPrimaryThreadPool.THREAD_POOL := TThreadPool.Create('Primary', 1, TThreadPool.NORMAL_PRIORITY);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.PrimaryThreadPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

