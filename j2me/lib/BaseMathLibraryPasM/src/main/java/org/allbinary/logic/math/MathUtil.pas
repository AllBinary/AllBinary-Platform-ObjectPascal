// Generated Code Do Not Modify
// package org.allbinary.logic.math
unit MathUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TMathUtil = class(TObject)
  public
    ACCURACY: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMathUtil;
    class function abRead_instance: TMathUtil; static;
    class property instance: TMathUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TMathUtil; static;
        function getTotalDigits(digits: Integer): Integer; virtual;
        function sqrt(value: Integer): Integer; virtual;
        function sqrtd(x: Integer): Double; virtual;
        function abs(value: Integer): Integer; virtual;
        function abslong(value: Int64): Int64; virtual;
        function min(value: Integer; value2: Integer): Integer; virtual;
        function max(value: Integer; value2: Integer): Integer; virtual;
  end;

implementation
uses
  JsType;


{AB:CODE}

procedure TMathUtil.InitFields;
begin
  Self.ACCURACY := 100;
end;
class procedure TMathUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMathUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMathUtil.abRead_instance: TMathUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TMathUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TMathUtil.getInstance: TMathUtil;
begin
        Exit(TMathUtil.instance);
end;
    

function TMathUtil.getTotalDigits(digits: Integer): Integer;
var
  total: Integer;
begin
        total := 0;
        while (digits) > (0) do begin
            digits := (digits) div (10);
            Inc(total);
        end;
        Exit(total);
end;
    

function TMathUtil.sqrt(value: Integer): Integer;
var
  accumulated: Integer;
  result_: Integer;
begin
        if (value) <= (1) then begin
            Exit(value);
        end;
        accumulated := TJava.SignedRightShift(value, 1);
        result_ := TJava.SignedRightShift(((accumulated) + (((value) div (accumulated)))), 1);
        repeat
            accumulated := result_;
            result_ := TJava.SignedRightShift(((accumulated) + (((value) div (accumulated)))), 1);
        until not ((accumulated) > (result_));
        Exit(accumulated);
end;
    

function TMathUtil.sqrtd(x: Integer): Double;
var
  result_: Double;
  index: Integer;
begin
        if (x) = (0) then begin
            Exit(0.0);
        end;
        if (x) < (0) then begin
            Exit(-1.0);
        end;
        result_ := x;
        for index := 0 to Self.ACCURACY - 1 do begin
            result_ := (((result_) + (((x) / (result_))))) / (2.0);
        end;
        Exit(result_);
end;
    

function TMathUtil.abs(value: Integer): Integer;
begin
        Exit(TJava.IfThen<System.Variant>(((value) < (0)), -value, value));
end;
    

function TMathUtil.abslong(value: Int64): Int64;
begin
        Exit(TJava.IfThen<System.Variant>(((value) < (0)), -value, value));
end;
    

function TMathUtil.min(value: Integer; value2: Integer): Integer;
begin
        Exit(TJava.IfThen<System.Variant>(((value) <= (value2)), value, value2));
end;
    

function TMathUtil.max(value: Integer; value2: Integer): Integer;
begin
        Exit(TJava.IfThen<System.Variant>(((value) >= (value2)), value, value2));
end;

function abConstructTMathUtil: TObject;
begin
  Result := TMathUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMathUtil, 'org.allbinary.logic.math.MathUtil', @abConstructTMathUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMathUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.math.MathUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

