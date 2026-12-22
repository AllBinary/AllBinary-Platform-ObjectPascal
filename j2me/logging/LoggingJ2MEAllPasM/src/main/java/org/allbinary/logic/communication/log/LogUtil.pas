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
// package org.allbinary.logic.communication.log
unit LogUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogFormatUtil, Log;

type
  {AB:TYPES}
  // ActualPlatform
  TLogUtil = class(TObject)
  public
    logFormatUtil: TLogFormatUtil;
    LOG_SUCCESS: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLogUtil;
    class function abRead_instance: TLogUtil; static;
    class property instance: TLogUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TLogUtil; static;
        constructor Create;
        procedure putL(log_: TLog); virtual;
        procedure putF(specialMessage: string; anyType: TObject; functionName: string); virtual;
        procedure putFS(specialMessage: string; className: string; functionName: string); virtual;
        procedure put(specialMessage: string; anyType: TObject; functionName: string; exception: TObject); virtual;
  end;

implementation
uses
  TsUtil, StringMaker, CommonSeps, CommonStrings;


{AB:CODE}

procedure TLogUtil.InitFields;
begin
  Self.logFormatUtil := TLogFormatUtil.getInstance();
  Self.LOG_SUCCESS := 'org.allbinary: ';
end;
class procedure TLogUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLogUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLogUtil.abRead_instance: TLogUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TLogUtil.getInstance: TLogUtil;
begin
        Exit(TLogUtil.instance);
end;
    

constructor TLogUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TLogUtil.putL(log_: TLog);
var
  specialMessage: string;
  anyType: TObject;
  functionName: string;
  exception: TObject;
begin
        specialMessage := log_.getSpecialMessage();
        anyType := TJava.Box(log_.getObject());
        functionName := log_.getFunctionName();
        exception := TJava.Box(log_.getThrowable());
        Self.put(specialMessage, TJava.Box(anyType), functionName, TJava.Box(exception));
end;
    

procedure TLogUtil.putF(specialMessage: string; anyType: TObject; functionName: string);
var
  className: string;
  message: string;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        className := TCommonStrings.getInstance().EMPTY;
        if (TJava.BinaryName(TJava.ToObject(anyType).ClassType)) <> ('') then begin
            className := TJava.NewString(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(TJava.BinaryName(TJava.ToObject(anyType).ClassType)).append(TCommonSeps.getInstance().COLON).append(TJava.IntToHexString(TTsUtil.getInstance().hashCode(TJava.Box(anyType)))).toString());
        end;
        message := Self.logFormatUtil.getS(className, functionName, specialMessage);
        Write(Self.LOG_SUCCESS);
        WriteLn(message);
    finally
        abT1.Free;
    end;
end;
    

procedure TLogUtil.putFS(specialMessage: string; className: string; functionName: string);
var
  message: string;
begin
        message := Self.logFormatUtil.getS(className, functionName, specialMessage);
        Write(Self.LOG_SUCCESS);
        WriteLn(message);
end;
    

procedure TLogUtil.put(specialMessage: string; anyType: TObject; functionName: string; exception: TObject);
var
  className: string;
  hashCodeValue: Integer;
  hexString: string;
  message: string;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        className := TCommonStrings.getInstance().EMPTY;
        if (TJava.BinaryName(TJava.ToObject(anyType).ClassType)) <> ('') then begin
            hashCodeValue := TTsUtil.getInstance().hashCode(TJava.Box(anyType));
            hexString := TJava.IntToHexString(hashCodeValue);
            className := TJava.NewString(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(TJava.BinaryName(TJava.ToObject(anyType).ClassType)).append(TCommonSeps.getInstance().COLON).append(hexString).toString());
        end;
        message := Self.logFormatUtil.get(className, functionName, specialMessage, TJava.Box(exception));
        Write(Self.LOG_SUCCESS);
        WriteLn(message);
    finally
        abT1.Free;
    end;
end;

function abConstructTLogUtil: TObject;
begin
  Result := TLogUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLogUtil, 'org.allbinary.logic.communication.log.LogUtil', @abConstructTLogUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLogUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.communication.log.LogUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

