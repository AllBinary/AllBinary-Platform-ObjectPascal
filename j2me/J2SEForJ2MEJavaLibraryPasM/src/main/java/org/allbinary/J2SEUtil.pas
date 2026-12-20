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
// package org.allbinary
unit J2SEUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  // J2SEForJ2ME
  TJ2SEUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TJ2SEUtil;
    class function abRead_instance: TJ2SEUtil; static;
    class property instance: TJ2SEUtil read abRead_instance;
    constructor Create;
        class function getInstance: TJ2SEUtil; static;
        function getHashMapAsArray(hashMap_: TJavaHashMap<TObject, TObject>): TArray<TObject>; virtual;
        function getMapAsArray(map: IMap<TObject, TObject>): TArray<TObject>; virtual;
        function getSetAsArray(set_: ISet<string>): TArray<TObject>; virtual;
  end;

implementation

{AB:CODE}
class procedure TJ2SEUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TJ2SEUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TJ2SEUtil.abRead_instance: TJ2SEUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TJ2SEUtil.Create;
begin
  inherited Create;
end;
    

class function TJ2SEUtil.getInstance: TJ2SEUtil;
begin
        Exit(TJ2SEUtil.instance);
end;
    

function TJ2SEUtil.getHashMapAsArray(hashMap_: TJavaHashMap<TObject, TObject>): TArray<TObject>;
var
  objectArray: TArray<TObject>;
begin
        objectArray := hashMap_.keySet().toArray();
        Exit(objectArray);
end;
    

function TJ2SEUtil.getMapAsArray(map: IMap<TObject, TObject>): TArray<TObject>;
var
  objectArray: TArray<TObject>;
begin
        objectArray := map.keySet().toArray();
        Exit(objectArray);
end;
    

function TJ2SEUtil.getSetAsArray(set_: ISet<string>): TArray<TObject>;
var
  objectArray: TArray<TObject>;
begin
        objectArray := set_.toArray();
        Exit(objectArray);
end;

function abConstructTJ2SEUtil: TObject;
begin
  Result := TJ2SEUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TJ2SEUtil, 'org.allbinary.J2SEUtil', @abConstructTJ2SEUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TJ2SEUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.J2SEUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

