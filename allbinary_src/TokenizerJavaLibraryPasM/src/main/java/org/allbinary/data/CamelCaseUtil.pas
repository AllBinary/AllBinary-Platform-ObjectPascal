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
// package org.allbinary.data
unit CamelCaseUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, StringMaker, CommonSeps;

type
  {AB:TYPES}
  TCamelCaseUtil = class(TObject)
  public
    commonSeps: TCommonSeps;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCamelCaseUtil;
    class function abRead_instance: TCamelCaseUtil; static;
    class property instance: TCamelCaseUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCamelCaseUtil; static;
        function getAsCamelCase(string_: string; stringBuilder: TStringMaker): string; virtual;
  end;

implementation
uses
  StringUtil, Tokenizer, BasicArrayList, BasicArrayListD;


{AB:CODE}

procedure TCamelCaseUtil.InitFields;
begin
  Self.commonSeps := TCommonSeps.getInstance();
end;
class procedure TCamelCaseUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCamelCaseUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCamelCaseUtil.abRead_instance: TCamelCaseUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCamelCaseUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCamelCaseUtil.getInstance: TCamelCaseUtil;
begin
        Exit(TCamelCaseUtil.instance);
end;
    

// throws Exception
function TCamelCaseUtil.getAsCamelCase(string_: string; stringBuilder: TStringMaker): string;
var
  stringValidationUtil_: TObject;
  list: TBasicArrayList;
  tokenizer_: TTokenizer;
  size: Integer;
  word: string;
  i: Integer;
function JIf_N66373: System.Variant;
begin
  if (word = '') then
    Result := word
  else
    Result := TStringMaker.Create().appendchar(UpCase(word[(0) + 1])).append(LowerCase(System.Copy(word, (1) + 1, MaxInt))).toString();
end;
begin
        tokenizer_ := nil;
    try
        stringValidationUtil_ := nil;
        stringBuilder.delete_(0, stringBuilder.length());
        list := TBasicArrayListD.Create();
        tokenizer_.Free; tokenizer_ := nil; tokenizer_ := TTokenizer.Create(Self.commonSeps.UNDERSCORE);
        tokenizer_.getTokensFromString(string_, list);
        size := list.size();
        
        for i := 0 to size - 1 do begin
            word := TJava.UnboxString(TJava.ToObject(list.get(i)));
            word := JIf_N66373();
            stringBuilder.append(word);
        end;
        Exit(stringBuilder.toString());
    finally
        tokenizer_.Free;
    end;
end;

function abConstructTCamelCaseUtil: TObject;
begin
  Result := TCamelCaseUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCamelCaseUtil, 'org.allbinary.data.CamelCaseUtil', @abConstructTCamelCaseUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCamelCaseUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.data.CamelCaseUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

