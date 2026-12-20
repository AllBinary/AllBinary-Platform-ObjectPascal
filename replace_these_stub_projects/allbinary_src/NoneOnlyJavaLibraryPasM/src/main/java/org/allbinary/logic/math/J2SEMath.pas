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
// package org.allbinary.logic.math
unit J2SEMath;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TJ2SEMath = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TJ2SEMath;
    class function abRead_instance: TJ2SEMath; static;
    class property instance: TJ2SEMath read abRead_instance;
    constructor Create;
        class function getInstance: TJ2SEMath; static;
        function round(value: Single): Integer; virtual;
        function abs(value: Single): Single; virtual;
        function absdouble(value: Double): Double; virtual;
  end;

implementation

{AB:CODE}
class procedure TJ2SEMath.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TJ2SEMath.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TJ2SEMath.abRead_instance: TJ2SEMath;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TJ2SEMath.Create;
begin
  inherited Create;
end;
    

class function TJ2SEMath.getInstance: TJ2SEMath;
begin
        Exit(TJ2SEMath.instance);
end;
    

function TJ2SEMath.round(value: Single): Integer;
begin
        Exit(System.Round(value));
end;
    

function TJ2SEMath.abs(value: Single): Single;
begin
        Exit(TJava.IfThen<System.Variant>(((value) < (0.0)), -value, value));
end;
    

function TJ2SEMath.absdouble(value: Double): Double;
begin
        Exit(TJava.IfThen<System.Variant>(((value) < (0.0)), -value, value));
end;

function abConstructTJ2SEMath: TObject;
begin
  Result := TJ2SEMath.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TJ2SEMath, 'org.allbinary.logic.math.J2SEMath', @abConstructTJ2SEMath);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TJ2SEMath.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.math.J2SEMath', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

