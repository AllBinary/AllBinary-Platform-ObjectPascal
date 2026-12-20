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
// package org.allbinary.logic
unit NullUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  // ActualPlatform
  TNullUtil = class(TObject)
  public
    NULL_OBJECT: TObject;
    NULL_CLASS: TClass;
    NULL_OBJECT_ARRAY: TArray<TObject>;
    NULL_CHAR_ARRAY: TArray<WideChar>;
    NULL_BYTE_ARRAY: TArray<ShortInt>;
    NULL_SHORT_ARRAY_ARRAY: TArray<TArray<SmallInt>>;
    NULL_INT_ARRAY: TArray<Integer>;
    NULL_INT_ARRAY_ARRAY: TArray<TArray<Integer>>;
    NULL_INT_ARRAY_ARRAY_ARRAY: TArray<TArray<TArray<Integer>>>;
    NULL_FLOAT_ARRAY: TArray<Single>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNullUtil;
    class function abRead_instance: TNullUtil; static;
    class property instance: TNullUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TNullUtil; static;
  end;

implementation
uses
  JsType;


{AB:CODE}

procedure TNullUtil.InitFields;
begin
  Self.NULL_OBJECT := TJava.Box(TObject.Create());
  Self.NULL_CLASS := TJava.ToObject(Self.NULL_OBJECT).ClassType;
  Self.NULL_OBJECT_ARRAY := TJava.EmptyObjectArray;
  Self.NULL_CHAR_ARRAY := nil;
  Self.NULL_BYTE_ARRAY := nil;
  Self.NULL_SHORT_ARRAY_ARRAY := TJava.NewArray2<SmallInt>(0, 0);
  Self.NULL_INT_ARRAY := nil;
  Self.NULL_INT_ARRAY_ARRAY := TJava.NewArray2<Integer>(0, 0);
  Self.NULL_INT_ARRAY_ARRAY_ARRAY := TJava.NewArray3<Integer>(0, 0, 0);
  Self.NULL_FLOAT_ARRAY := nil;
end;
class procedure TNullUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNullUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullUtil.abRead_instance: TNullUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TNullUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TNullUtil.getInstance: TNullUtil;
begin
        Exit(TNullUtil.instance);
end;

function abConstructTNullUtil: TObject;
begin
  Result := TNullUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullUtil, 'org.allbinary.logic.NullUtil', @abConstructTNullUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.NullUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

