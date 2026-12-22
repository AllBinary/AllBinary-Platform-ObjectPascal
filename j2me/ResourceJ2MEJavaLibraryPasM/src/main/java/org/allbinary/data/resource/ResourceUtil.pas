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
  // J2ME
  TResourceUtil = class(TObject)
  public
    logUtil: TLogUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TResourceUtil;
    class function abRead_instance: TResourceUtil; static;
    class property instance: TResourceUtil read abRead_instance write abValue_instance;
    procedure InitFields;
        class function getInstance: TResourceUtil; static;
        constructor Create;
        procedure setLoadingPaths(path: string; ext: string); virtual;
        function getResourceAsStream(resource: string): TInputStream; virtual;
        function getResourceAsStreamAtStart(resource: string; startIndex: Integer): TInputStream;
        procedure addResource(resource: string; value: Integer); virtual;
  end;

implementation
uses
  StringMaker, CommonSeps, CommonStrings;


{AB:CODE}

procedure TResourceUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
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
        Self.logUtil.putF(TCommonStrings.getInstance().NOT_IMPLEMENTED, TJava.Box(Self), 'setLoadingPaths');
end;
    

// throws Exception
function TResourceUtil.getResourceAsStream(resource: string): TInputStream;
var
  inputStream: TInputStream;
  stringMaker_: TStringMaker;
  index: Integer;
  resourcePath: string;
  RES: string;
  COLON: string;
  RESOURCE_STRING: string;
begin
        stringMaker_ := nil;
    try
        inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resource);
        if (inputStream) = (nil) then begin
            inputStream := Self.getResourceAsStreamAtStart(resource, 2);
            if (inputStream) = (nil) then begin
                inputStream := Self.getResourceAsStreamAtStart(resource, 1);
                if (inputStream) = (nil) then begin
                    stringMaker_.Free; stringMaker_ := nil; stringMaker_ := TStringMaker.Create();
                    index := (RPos(TJava.ToString('/'), resource) - 1);
                    resourcePath := System.Copy(resource, ((index) + (1)) + 1, MaxInt);
                    inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                    if (inputStream) = (nil) then begin
                        resourcePath := System.Copy(resource, (index) + 1, MaxInt);
                        inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                        if (inputStream) = (nil) then begin
                            RES := 'res';
                            resourcePath := stringMaker_.append(RES).append(System.Copy(resource, (index) + 1, MaxInt)).toString();
                            inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                            if (inputStream) = (nil) then begin
                                stringMaker_.delete_(0, stringMaker_.length());
                                resourcePath := stringMaker_.append('/').append(RES).append(System.Copy(resource, (index) + 1, MaxInt)).toString();
                                inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                                COLON := TCommonSeps.getInstance().COLON;
                                if (inputStream) = (nil) then begin
                                    stringMaker_.delete_(0, stringMaker_.length());
                                    resourcePath := stringMaker_.append(RES).append(COLON).append(System.Copy(resource, (index) + 1, MaxInt)).toString();
                                    inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                                    if (inputStream) = (nil) then begin
                                        stringMaker_.delete_(0, stringMaker_.length());
                                        resourcePath := stringMaker_.append(RES).append(COLON).append(System.Copy(resource, ((index) + (1)) + 1, MaxInt)).toString();
                                        inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                                        if (inputStream) = (nil) then begin
                                            RESOURCE_STRING := 'resource';
                                            stringMaker_.delete_(0, stringMaker_.length());
                                            resourcePath := stringMaker_.append(RESOURCE_STRING).append(COLON).append(System.Copy(resource, (index) + 1, MaxInt)).toString();
                                            inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                                            if (inputStream) = (nil) then begin
                                                stringMaker_.delete_(0, stringMaker_.length());
                                                resourcePath := stringMaker_.append(RESOURCE_STRING).append(COLON).append(System.Copy(resource, ((index) + (1)) + 1, MaxInt)).toString();
                                                inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
                                                if (inputStream) = (nil) then begin
                                                    stringMaker_.delete_(0, stringMaker_.length());
                                                    raise SysUtils.Exception.Create(stringMaker_.append('Unable to obtain: ').append(resource).toString());
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        Exit(inputStream);
    finally
        stringMaker_.Free;
    end;
end;
    

// throws Exception
function TResourceUtil.getResourceAsStreamAtStart(resource: string; startIndex: Integer): TInputStream;
var
  stringMaker_: TStringMaker;
  index: Integer;
  resourcePath: string;
  inputStream: TInputStream;
begin
        stringMaker_ := nil;
    try
        stringMaker_.Free; stringMaker_ := nil; stringMaker_ := TStringMaker.Create();
        index := (System.Pos(TJava.ToString(TCommonSeps.getInstance().COLON), resource) - 1);
        resourcePath := System.Copy(resource, ((index) + (startIndex)) + 1, MaxInt);
        inputStream := TClassLoader.getSystemClassLoader().getResourceAsStream(resourcePath);
        if (inputStream) <> (nil) then begin
            Exit(inputStream);
        end;
        Exit(inputStream);
    finally
        stringMaker_.Free;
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

