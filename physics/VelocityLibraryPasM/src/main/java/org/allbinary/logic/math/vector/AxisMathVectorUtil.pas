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
// package org.allbinary.logic.math.vector
unit AxisMathVectorUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, NoDecimalTrigTable;

type
  {AB:TYPES}
  TAxisMathVectorUtil = class(TObject)
  public
    noDecimalTrigTable: TNoDecimalTrigTable;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAxisMathVectorUtil;
    class function abRead_instance: TAxisMathVectorUtil; static;
    class property instance: TAxisMathVectorUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TAxisMathVectorUtil; static;
        function calculateX(magnitude: Int64; angle: Integer): Int64; virtual;
        function calculateY(magnitude: Int64; angle: Integer): Int64; virtual;
        function calculateZ(magnitude: Int64; otherAngle: Integer): Int64; virtual;
  end;

implementation

{AB:CODE}

procedure TAxisMathVectorUtil.InitFields;
begin
  Self.noDecimalTrigTable := TNoDecimalTrigTable.getInstance();
end;
class procedure TAxisMathVectorUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAxisMathVectorUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAxisMathVectorUtil.abRead_instance: TAxisMathVectorUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAxisMathVectorUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TAxisMathVectorUtil.getInstance: TAxisMathVectorUtil;
begin
        Exit(TAxisMathVectorUtil.instance);
end;
    

function TAxisMathVectorUtil.calculateX(magnitude: Int64; angle: Integer): Int64;
begin
        Exit(((magnitude) * (Self.noDecimalTrigTable.cos(angle))) div (10));
end;
    

function TAxisMathVectorUtil.calculateY(magnitude: Int64; angle: Integer): Int64;
begin
        Exit(((magnitude) * (Self.noDecimalTrigTable.sin(angle))) div (10));
end;
    

function TAxisMathVectorUtil.calculateZ(magnitude: Int64; otherAngle: Integer): Int64;
begin
        Exit(((magnitude) * (Self.noDecimalTrigTable.sin(otherAngle))) div (10));
end;

function abConstructTAxisMathVectorUtil: TObject;
begin
  Result := TAxisMathVectorUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAxisMathVectorUtil, 'org.allbinary.logic.math.vector.AxisMathVectorUtil', @abConstructTAxisMathVectorUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAxisMathVectorUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.math.vector.AxisMathVectorUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

