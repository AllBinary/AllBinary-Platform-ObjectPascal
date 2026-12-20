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
unit VectorUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TVectorUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TVectorUtil;
    class function abRead_instance: TVectorUtil; static;
    class property instance: TVectorUtil read abRead_instance;
    constructor Create;
        class function getInstance: TVectorUtil; static;
        function getSize(anyType: TObject): Integer; virtual;
        function elementAt(anyType: TObject; index: Integer): TObject; virtual;
  end;

implementation

{AB:CODE}
class procedure TVectorUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TVectorUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TVectorUtil.abRead_instance: TVectorUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TVectorUtil.Create;
begin
  inherited Create;
end;
    

class function TVectorUtil.getInstance: TVectorUtil;
begin
        Exit(TVectorUtil.instance);
end;
    

function TVectorUtil.getSize(anyType: TObject): Integer;
var
  vector: TJavaVector<TObject>;
begin
        vector := TJavaVector<TObject>(TJava.ToObject(anyType));
        Exit(vector.size());
end;
    

function TVectorUtil.elementAt(anyType: TObject; index: Integer): TObject;
var
  vector: TJavaVector<TObject>;
begin
        vector := TJavaVector<TObject>(TJava.ToObject(anyType));
        Exit(TJava.Box(vector.elementAt(index)));
end;

function abConstructTVectorUtil: TObject;
begin
  Result := TVectorUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TVectorUtil, 'org.allbinary.logic.VectorUtil', @abConstructTVectorUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TVectorUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.VectorUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

