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
// package org.allbinary.util
unit EnumerationUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  // ArkTs does not have this.  So this is for the ArkTs build.
  TEnumerationUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TEnumerationUtil;
    class function abRead_instance: TEnumerationUtil; static;
    class property instance: TEnumerationUtil read abRead_instance;
    constructor Create;
        class function getInstance: TEnumerationUtil; static;
        function hasMoreElements(enumeration: TObject): Boolean; virtual;
        function nextElement(enumeration: TObject): TObject; virtual;
        function getAsArray(enumeration: TObject): TArray<TObject>; virtual;
  end;

implementation
uses
  BasicArrayListD, BasicArrayList, JsType, JsMethod;


{AB:CODE}
class procedure TEnumerationUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TEnumerationUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TEnumerationUtil.abRead_instance: TEnumerationUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TEnumerationUtil.Create;
begin
  inherited Create;
end;
    

class function TEnumerationUtil.getInstance: TEnumerationUtil;
begin
        Exit(TEnumerationUtil.instance);
end;
    

function TEnumerationUtil.hasMoreElements(enumeration: TObject): Boolean;
begin
        Exit(TJava.EnumerationHasMoreElements(enumeration));
end;
    

function TEnumerationUtil.nextElement(enumeration: TObject): TObject;
begin
        Exit(TJava.Box(TJava.EnumerationNextElement(enumeration)));
end;
    

function TEnumerationUtil.getAsArray(enumeration: TObject): TArray<TObject>;
var
  basicArrayList_: TBasicArrayList;
begin
        basicArrayList_ := TBasicArrayListD.Create();
        while Self.hasMoreElements(enumeration) do begin
            basicArrayList_.add(TJava.Box(Self.nextElement(enumeration)));
        end;
        Exit(basicArrayList_.toArray());
end;

function abConstructTEnumerationUtil: TObject;
begin
  Result := TEnumerationUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TEnumerationUtil, 'org.allbinary.util.EnumerationUtil', @abConstructTEnumerationUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TEnumerationUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.util.EnumerationUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

