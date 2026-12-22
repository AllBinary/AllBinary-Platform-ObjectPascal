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
// package org.allbinary.data.resource
unit ResourceUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil;

type
  {AB:TYPES}
  // J2SE - PC
  TResourceUtil = class(TObject)
  public
    logUtil: TLogUtil;
    path: string;
    ext: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TResourceUtil;
    class function abRead_instance: TResourceUtil; static;
    class property instance: TResourceUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TResourceUtil; static;
        constructor Create;
        procedure setLoadingPaths(path: string; ext: string); virtual;
        procedure setClassLoader(classLoader: TClassLoader); virtual;
        function getResourceAsStream(resource: string): TInputStream; virtual;
        function getResourceAsStreamAtStart(resource: string; startIndex: Integer): TInputStream;
        procedure addResource(resource: string; value: Integer); virtual;
  end;

implementation
uses
  StreamUtil, StringMaker, StringUtil;


{AB:CODE}

procedure TResourceUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.path := TStringUtil.getInstance().EMPTY_STRING;
  Self.ext := TStringUtil.getInstance().EMPTY_STRING;
end;
class procedure TResourceUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TResourceUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TResourceUtil.abRead_instance: TResourceUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TResourceUtil.getInstance: TResourceUtil;
begin
        Exit(TResourceUtil.instance);
end;
    

constructor TResourceUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TResourceUtil.setLoadingPaths(path: string; ext: string);
begin
        Self.path := path;
        Self.ext := ext;
end;
    

procedure TResourceUtil.setClassLoader(classLoader: TClassLoader);
begin
end;
    

// throws Exception
function TResourceUtil.getResourceAsStream(resource: string): TInputStream;
var
  inputStream: TInputStream;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        inputStream := Self.getResourceAsStreamAtStart(resource, 2);
        if (inputStream) = (nil) then begin
            inputStream := Self.getResourceAsStreamAtStart(resource, 1);
            if (inputStream) = (nil) then begin
                raise SysUtils.Exception.Create(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('Unable to obtain: ').append(resource).toString());
            end;
        end;
        Exit(inputStream);
    finally
        abT1.Free;
    end;
end;
    

// throws Exception
function TResourceUtil.getResourceAsStreamAtStart(resource: string; startIndex: Integer): TInputStream;
var
  inputStream: TInputStream;
  byteArray: TArray<ShortInt>;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        inputStream := TFileInputStream.Create(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(Self.path).append(resource).append(Self.ext).toString());
        if (inputStream) <> (nil) then begin
            byteArray := TJava.NewArray<ShortInt>(inputStream.available());
            TStreamUtil.getInstance().getByteArray(inputStream, TByteArrayOutputStream.Create, byteArray);
            Exit(TByteArrayInputStream.Create(byteArray));
        end;
        Exit(inputStream);
    finally
        abT1.Free;
    end;
end;
    

procedure TResourceUtil.addResource(resource: string; value: Integer);
begin
end;

function abConstructTResourceUtil: TObject;
begin
  Result := TResourceUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TResourceUtil, 'org.allbinary.data.resource.ResourceUtil', @abConstructTResourceUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TResourceUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.data.resource.ResourceUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

