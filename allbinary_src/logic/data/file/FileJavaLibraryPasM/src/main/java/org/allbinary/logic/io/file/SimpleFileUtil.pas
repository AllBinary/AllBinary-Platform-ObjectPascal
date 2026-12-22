{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
unit SimpleFileUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, NullUtil, LogUtil, StreamUtil, CommonStrings, BasicArrayList;

type
  {AB:TYPES}
  TSimpleFileUtil = class(TObject)
  public
    logUtil: TLogUtil;
    NULL_WRITER: TWriter;
    NULL_READER: TReader;
    commonStrings: TCommonStrings;
    nullUtil: TNullUtil;
    streamUtil: TStreamUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSimpleFileUtil;
    class function abRead_instance: TSimpleFileUtil; static;
    class property instance: TSimpleFileUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TSimpleFileUtil; static;
        class function nullOutputStream: TOutputStream; static;
        class function nullWriter: TWriter; static;
        class function nullReader: TReader; static;
        function loadFileAsList(inputStream: TInputStream; max: Integer; byteArray1: TArray<ShortInt>): TBasicArrayList; virtual;
        function loadFileAsListReturnLine(inputStream: TInputStream; max: Integer; byteArray1: TArray<ShortInt>; includeReturnLine: Integer): TBasicArrayList; virtual;
        function createStringFromArrayOfStrings(stringArray: TArray<string>): string; virtual;
  end;

implementation
uses
  NullOutputStream, NullReader, NullWriter, StringMaker, BasicArrayListD;


{AB:CODE}

procedure TSimpleFileUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.NULL_WRITER := TSimpleFileUtil.nullWriter();
  Self.NULL_READER := TSimpleFileUtil.nullReader();
  Self.commonStrings := TCommonStrings.getInstance();
  Self.nullUtil := TNullUtil.getInstance();
  Self.streamUtil := TStreamUtil.getInstance();
end;
class procedure TSimpleFileUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSimpleFileUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSimpleFileUtil.abRead_instance: TSimpleFileUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TSimpleFileUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TSimpleFileUtil.getInstance: TSimpleFileUtil;
begin
        Exit(TSimpleFileUtil.instance);
end;
    

class function TSimpleFileUtil.nullOutputStream: TOutputStream;
begin
        Exit(TNullOutputStream.NULL_OUTPUT_STREAM);
end;
    

class function TSimpleFileUtil.nullWriter: TWriter;
begin
        Exit(TNullWriter.NULL_WRITER);
end;
    

class function TSimpleFileUtil.nullReader: TReader;
begin
        Exit(TNullReader.NULL_READER);
end;
    

function TSimpleFileUtil.loadFileAsList(inputStream: TInputStream; max: Integer; byteArray1: TArray<ShortInt>): TBasicArrayList;
begin
        Exit(Self.loadFileAsListReturnLine(inputStream, max, byteArray1, 0));
end;
    

function TSimpleFileUtil.loadFileAsListReturnLine(inputStream: TInputStream; max: Integer; byteArray1: TArray<ShortInt>; includeReturnLine: Integer): TBasicArrayList;
var
  stringList: TBasicArrayList;
  byteArray: TArray<ShortInt>;
  outputStream2: TByteArrayOutputStream;
  size: Integer;
  index: Integer;
  startIndex: Integer;
  returnLine: Integer;
  s: string;
begin
        stringList := TBasicArrayListD.Create();
        if (inputStream) = (nil) then begin
            Exit(stringList);
        end;
        byteArray := Self.nullUtil.NULL_BYTE_ARRAY;
        try
            outputStream2 := TByteArrayOutputStream.Create;
            byteArray := Self.streamUtil.getByteArray(inputStream, outputStream2, byteArray1);
            Self.streamUtil.close(inputStream);
        except
            on e: SysUtils.Exception do begin
            Self.streamUtil.close(inputStream);
            Self.logUtil.put(Self.commonStrings.EXCEPTION, TJava.Box(Self), Self.commonStrings.ADD, TJava.Box(e));
            end;
        end;
        if (byteArray) = (nil) then begin
            Exit(stringList);
        end;
        size := System.Length(byteArray);
        index := 0;
        
        returnLine := 0;
        while (index) < (size) do begin
            startIndex := index;
            while ((index) < ((size) - (1))) and ((byteArray[index]) <> (Ord(#10))) do begin
                Inc(index);
            end;
            if (includeReturnLine) = (0) then begin
                if ((index) > (0)) and ((byteArray[(index) - (1)]) = (Ord(#13))) then begin
                    returnLine := 1;
                end else begin
                    returnLine := 0;
                end;
            end;
            s := TJava.NewString(byteArray, startIndex, ((((index) + (includeReturnLine)) - (returnLine)) - (startIndex)));
            stringList.add(TJava.Box(s));
            Inc(index);
        end;
        Exit(stringList);
end;
    

function TSimpleFileUtil.createStringFromArrayOfStrings(stringArray: TArray<string>): string;
var
  stringMaker_: TStringMaker;
  size: Integer;
  index: Integer;
begin
        stringMaker_ := nil;
    try
        stringMaker_.Free; stringMaker_ := nil; stringMaker_ := TStringMaker.Create();
        size := System.Length(stringArray);
        for index := 0 to size - 1 do begin
            stringMaker_.append(stringArray[index]);
        end;
        Exit(stringMaker_.toString());
    finally
        stringMaker_.Free;
    end;
end;

function abConstructTSimpleFileUtil: TObject;
begin
  Result := TSimpleFileUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSimpleFileUtil, 'org.allbinary.logic.io.file.SimpleFileUtil', @abConstructTSimpleFileUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSimpleFileUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.file.SimpleFileUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

