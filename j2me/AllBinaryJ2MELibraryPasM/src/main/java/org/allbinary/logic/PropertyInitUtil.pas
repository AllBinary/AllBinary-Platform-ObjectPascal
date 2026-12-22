{
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.logic
unit PropertyInitUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPropertyInitUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPropertyInitUtil;
    class function abRead_instance: TPropertyInitUtil; static;
    class property instance: TPropertyInitUtil read abRead_instance;
    constructor Create;
        class function getInstance(value: Integer): TPropertyInitUtil; static;
  end;

implementation
uses
  LogUtil, StringMaker, CommonStrings;


{AB:CODE}
class procedure TPropertyInitUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPropertyInitUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPropertyInitUtil.abRead_instance: TPropertyInitUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPropertyInitUtil.Create;
begin
  inherited Create;
end;
    

class function TPropertyInitUtil.getInstance(value: Integer): TPropertyInitUtil;
var
  commonStrings_: TCommonStrings;
  logUtil_: TLogUtil;
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        commonStrings_ := TCommonStrings.getInstance();
        logUtil_ := TLogUtil.getInstance();
        logUtil_.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('PropertyInitUtil: ').appendint(value).toString(), TJava.Box(logUtil_), commonStrings_.CONSTRUCTOR_);
        Exit(TPropertyInitUtil.instance);
    finally
        abT1.Free;
    end;
end;

function abConstructTPropertyInitUtil: TObject;
begin
  Result := TPropertyInitUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPropertyInitUtil, 'org.allbinary.logic.PropertyInitUtil', @abConstructTPropertyInitUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPropertyInitUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.PropertyInitUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

