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
// package org.allbinary.graphics
unit PointFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GPoint;

type
  {AB:TYPES}
  TPointFactory = class(TObject)
  public
    ZERO_ZERO: TGPoint;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPointFactory;
    class function abRead_instance: TPointFactory; static;
    class property instance: TPointFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TPointFactory; static;
        procedure init; virtual;
        constructor Create;
        function createXY(x: Integer; y: Integer): TGPoint; virtual;
        function createXYZ(x: Integer; y: Integer; z: Integer): TGPoint; virtual;
  end;

implementation
uses
  JsType, JsMethod, JsConstructor, JsProperty;


{AB:CODE}

procedure TPointFactory.InitFields;
begin
  Self.ZERO_ZERO := Self.createXYZ(0, 0, 0);
end;
class procedure TPointFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPointFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPointFactory.abRead_instance: TPointFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TPointFactory.getInstance: TPointFactory;
begin
        Exit(TPointFactory.instance);
end;
    

procedure TPointFactory.init;
begin
end;
    

constructor TPointFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TPointFactory.createXY(x: Integer; y: Integer): TGPoint;
begin
        Exit(TGPoint.Create(x, y, 0));
end;
    

function TPointFactory.createXYZ(x: Integer; y: Integer; z: Integer): TGPoint;
begin
        Exit(TGPoint.Create(x, y, z));
end;

function abConstructTPointFactory: TObject;
begin
  Result := TPointFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPointFactory, 'org.allbinary.graphics.PointFactory', @abConstructTPointFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPointFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.PointFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

