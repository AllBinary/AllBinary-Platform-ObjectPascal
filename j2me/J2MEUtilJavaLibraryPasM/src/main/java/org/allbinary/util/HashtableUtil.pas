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
// package org.allbinary.util
unit HashtableUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, EnumerationUtil, ABHashtable, BasicArrayList;

type
  {AB:TYPES}
  THashtableUtil = class(TObject)
  public
    enumerationUtil: TEnumerationUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: THashtableUtil;
    class function abRead_instance: THashtableUtil; static;
    class property instance: THashtableUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: THashtableUtil; static;
        procedure putAll(fromHashtable: TABHashtable<TObject, TObject>; hashtable: TABHashtable<TObject, TObject>); virtual;
        function getKeysAsArray(hashtable: TABHashtable<TObject, TObject>): TArray<TObject>; virtual;
        function getKeysAsList(hashtable: TABHashtable<TObject, TObject>): TBasicArrayList; virtual;
  end;

implementation
uses
  BasicArrayListS, JsType;


{AB:CODE}

procedure THashtableUtil.InitFields;
begin
  Self.enumerationUtil := TEnumerationUtil.getInstance();
end;
class procedure THashtableUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := THashtableUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function THashtableUtil.abRead_instance: THashtableUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor THashtableUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function THashtableUtil.getInstance: THashtableUtil;
begin
        Exit(THashtableUtil.instance);
end;
    

procedure THashtableUtil.putAll(fromHashtable: TABHashtable<TObject, TObject>; hashtable: TABHashtable<TObject, TObject>);
var
  enumeration: TObject;
  keyCanBeNull: TObject;
  valueCanBeNull: TObject;
begin
        enumeration := fromHashtable.keys();
        
        
        while Self.enumerationUtil.hasMoreElements(enumeration) do begin
            keyCanBeNull := TJava.Box(Self.enumerationUtil.nextElement(enumeration));
            valueCanBeNull := TJava.Box(hashtable.get(TJava.Box(keyCanBeNull)));
            if (valueCanBeNull) = (nil) then begin
            end else begin
                hashtable.put(TJava.Box(keyCanBeNull), TJava.Box(valueCanBeNull));
            end;
        end;
end;
    

function THashtableUtil.getKeysAsArray(hashtable: TABHashtable<TObject, TObject>): TArray<TObject>;
var
  objectArray: TArray<TObject>;
  index: Integer;
  enumeration: TObject;
begin
        objectArray := TJava.NewArray<TObject>(hashtable.size());
        index := 0;
        enumeration := hashtable.keys();
        while Self.enumerationUtil.hasMoreElements(enumeration) do begin
            objectArray[TJava.PostInc(index)] := Self.enumerationUtil.nextElement(enumeration);
        end;
        Exit(objectArray);
end;
    

function THashtableUtil.getKeysAsList(hashtable: TABHashtable<TObject, TObject>): TBasicArrayList;
var
  list: TBasicArrayList;
  enumeration: TObject;
begin
        list := TBasicArrayListS.Create(hashtable.size());
        enumeration := hashtable.keys();
        while Self.enumerationUtil.hasMoreElements(enumeration) do begin
            list.add(TJava.Box(Self.enumerationUtil.nextElement(enumeration)));
        end;
        Exit(list);
end;

function abConstructTHashtableUtil: TObject;
begin
  Result := THashtableUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(THashtableUtil, 'org.allbinary.util.HashtableUtil', @abConstructTHashtableUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}THashtableUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.util.HashtableUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

