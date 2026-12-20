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
// package org.allbinary.logic.io.path
unit AbPathData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAbPathData = class(TObject)
  public
    EXTENSION_SEP: string;
    SEPARATORCHAR: WideChar;
    SEPARATOR: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAbPathData;
    class function abRead_instance: TAbPathData; static;
    class property instance: TAbPathData read abRead_instance;
    procedure InitFields;
        class function getInstance: TAbPathData; static;
        constructor Create;
        function getExtensionIndex(filePath: string): Integer; virtual;
        function getExtensionWithDot(filePath: string): string; virtual;
        function getExtension(filePath: string): string; virtual;
        function getNameFromPath(path: string): string; virtual;
        function removeNameFromPath(path: string): string; virtual;
  end;

implementation
uses
  FilePathData, StringUtil, CommonSeps;


{AB:CODE}

procedure TAbPathData.InitFields;
begin
  Self.EXTENSION_SEP := TCommonSeps.getInstance().PERIOD;
  Self.SEPARATORCHAR := '/';
  Self.SEPARATOR := TCommonSeps.getInstance().FORWARD_SLASH;
end;
class procedure TAbPathData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAbPathData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAbPathData.abRead_instance: TAbPathData;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TAbPathData.getInstance: TAbPathData;
begin
        Exit(TAbPathData.instance);
end;
    

constructor TAbPathData.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TAbPathData.getExtensionIndex(filePath: string): Integer;
var
  indexOfFileExtensionDelmiter: Integer;
  indexOfLatDelimiter: Integer;
begin
        indexOfFileExtensionDelmiter := (RPos(TJava.ToString(Self.EXTENSION_SEP), filePath) - 1);
        indexOfLatDelimiter := (RPos(TJava.ToString(Self.SEPARATORCHAR), filePath) - 1);
        if (indexOfFileExtensionDelmiter) < (0) then begin
            Exit(-1);
        end;
        if (indexOfFileExtensionDelmiter) < (indexOfLatDelimiter) then begin
            Exit(-1);
        end;
        Exit(indexOfFileExtensionDelmiter);
end;
    

function TAbPathData.getExtensionWithDot(filePath: string): string;
var
  indexOfFileExtensionDelmiter: Integer;
  extension: string;
begin
        indexOfFileExtensionDelmiter := Self.getExtensionIndex(filePath);
        extension := TStringUtil.getInstance().EMPTY_STRING;
        if (indexOfFileExtensionDelmiter) >= (0) then begin
            extension := System.Copy(filePath, (indexOfFileExtensionDelmiter) + 1, MaxInt);
        end;
        Exit(extension);
end;
    

function TAbPathData.getExtension(filePath: string): string;
var
  indexOfFileExtensionDelmiter: Integer;
  extension: string;
begin
        indexOfFileExtensionDelmiter := Self.getExtensionIndex(filePath);
        extension := TStringUtil.getInstance().EMPTY_STRING;
        if (indexOfFileExtensionDelmiter) >= (0) then begin
            extension := System.Copy(filePath, ((indexOfFileExtensionDelmiter) + (1)) + 1, MaxInt);
        end;
        Exit(extension);
end;
    

function TAbPathData.getNameFromPath(path: string): string;
var
  endIndex: Integer;
  categoryName: string;
begin
        endIndex := (RPos(TJava.ToString(Self.SEPARATORCHAR), path) - 1);
        if (endIndex) < (0) then begin
            endIndex := (RPos(TJava.ToString(TFilePathData.getInstance().SEPARATORCHAR), path) - 1);
        end;
        if (endIndex) < (0) then begin
            Exit(path);
        end;
        if (System.Length(path)) = ((endIndex) + (1)) then begin
            categoryName := System.Copy(path, (0) + 1, (endIndex) - (0));
            Exit(Self.getNameFromPath(categoryName));
        end else begin
            categoryName := System.Copy(path, ((endIndex) + (1)) + 1, MaxInt);
            Exit(categoryName);
        end;
end;
    

function TAbPathData.removeNameFromPath(path: string): string;
var
  endIndex: Integer;
  pathWithoutName: string;
begin
        endIndex := (RPos(TJava.ToString(Self.SEPARATORCHAR), path) - 1);
        if (endIndex) < (0) then begin
            endIndex := (RPos(TJava.ToString(TFilePathData.getInstance().SEPARATORCHAR), path) - 1);
        end;
        if (endIndex) < (0) then begin
            Exit(TStringUtil.getInstance().EMPTY_STRING);
        end;
        if (System.Length(path)) = ((endIndex) + (1)) then begin
            Exit(Self.removeNameFromPath(System.Copy(path, (0) + 1, ((endIndex) - (1)) - (0))));
        end else begin
            pathWithoutName := System.Copy(path, (0) + 1, (endIndex) - (0));
            Exit(pathWithoutName);
        end;
end;

function abConstructTAbPathData: TObject;
begin
  Result := TAbPathData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAbPathData, 'org.allbinary.logic.io.path.AbPathData', @abConstructTAbPathData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAbPathData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.path.AbPathData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

