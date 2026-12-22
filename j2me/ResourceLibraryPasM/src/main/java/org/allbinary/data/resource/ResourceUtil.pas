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
  // J2SE - J2ME
  TResourceUtil = class(TObject)
  public
    logUtil: TLogUtil;
    class var classLoader: TObject;
    class var instance: TResourceUtil;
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
  NullUtil, StringMaker, CommonSeps, CommonStrings;


{AB:CODE}

procedure TResourceUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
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
        Self.logUtil.putF(TCommonStrings.getInstance().NOT_IMPLEMENTED, TJava.Box(Self), 'setLoadingPaths');
end;
    

procedure TResourceUtil.setClassLoader(classLoader: TClassLoader);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('Resource Loader: ').append(TJava.BinaryName(TJava.ToObject(classLoader).ClassType)).toString(), TJava.Box(Self), 'setClassLoader');
        TResourceUtil.classLoader := classLoader;
    finally
        abT1.Free;
    end;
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
  commonSeps_: TCommonSeps;
  index: Integer;
  resourcePath: string;
  inputStream: TInputStream;
  classLoader: TClassLoader;
begin
        commonSeps_ := TCommonSeps.getInstance();
        index := (System.Pos(TJava.ToString(commonSeps_.COLON), resource) - 1);
        resourcePath := System.Copy(resource, ((index) + (startIndex)) + 1, MaxInt);
        inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
        if (inputStream) <> (nil) then begin
            Exit(inputStream);
        end;
        classLoader := TClassLoader(TJava.ToObject(TResourceUtil.classLoader));
        inputStream := classLoader.getResourceAsStream(resourcePath);
        if (inputStream) <> (nil) then begin
            Exit(inputStream);
        end;
        inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
        if (inputStream) <> (nil) then begin
            Exit(inputStream);
        end;
        Exit(inputStream);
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
  TResourceUtil.classLoader := TJava.Box(TNullUtil.getInstance().NULL_OBJECT);
  TResourceUtil.instance := TResourceUtil.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.data.resource.ResourceUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

