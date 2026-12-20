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
// package org.allbinary.logic.java.exception
unit ExceptionUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  // ActualPlatform
  TExceptionUtil = class(TObject)
  public
    NONE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TExceptionUtil;
    class function abRead_instance: TExceptionUtil; static;
    class property instance: TExceptionUtil read abRead_instance;
    class var abValue_PRETEND_EXCEPTION: SysUtils.Exception;
    class function abRead_PRETEND_EXCEPTION: SysUtils.Exception; static;
    class property PRETEND_EXCEPTION: SysUtils.Exception read abRead_PRETEND_EXCEPTION;
    procedure InitFields;
        class function getInstance: TExceptionUtil; static;
        constructor Create;
        function getStackTrace(e: SysUtils.Exception): string; virtual;
  end;

implementation

{AB:CODE}

procedure TExceptionUtil.InitFields;
begin
  Self.NONE := 'No Stack Trace';
end;
class procedure TExceptionUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TExceptionUtil.Create();
      abValue_PRETEND_EXCEPTION := SysUtils.Exception.Create('Not Really An Exception');
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TExceptionUtil.abRead_instance: TExceptionUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

class function TExceptionUtil.abRead_PRETEND_EXCEPTION: SysUtils.Exception;
begin
  abInitStatics();
  Result := abValue_PRETEND_EXCEPTION;
end;

    

class function TExceptionUtil.getInstance: TExceptionUtil;
begin
        Exit(TExceptionUtil.instance);
end;
    

constructor TExceptionUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TExceptionUtil.getStackTrace(e: SysUtils.Exception): string;
var
  byteArrayOutputStream: TByteArrayOutputStream;
  printStream_: TOutputStream;
  output: string;
begin
        if (e) <> (nil) then begin
            byteArrayOutputStream := TByteArrayOutputStream.Create;
            printStream_ := byteArrayOutputStream;
            TJava.PrintStackTrace(e, printStream_);
            output := byteArrayOutputStream.toString();
            Exit(TJava.NewString(output));
        end;
        Exit(Self.NONE);
end;

function abConstructTExceptionUtil: TObject;
begin
  Result := TExceptionUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TExceptionUtil, 'org.allbinary.logic.java.exception.ExceptionUtil', @abConstructTExceptionUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TExceptionUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.java.exception.ExceptionUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

