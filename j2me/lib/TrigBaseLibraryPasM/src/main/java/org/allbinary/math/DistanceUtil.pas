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
// package org.allbinary.math
unit DistanceUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, MathUtil;

type
  {AB:TYPES}
  TDistanceUtil = class(TObject)
  public
    mathUtil: TMathUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDistanceUtil;
    class function abRead_instance: TDistanceUtil; static;
    class property instance: TDistanceUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TDistanceUtil; static;
        function getDistance(x1: Integer; y1: Integer; x2: Integer; y2: Integer): Integer; virtual;
  end;

implementation

{AB:CODE}

procedure TDistanceUtil.InitFields;
begin
  Self.mathUtil := TMathUtil.getInstance();
end;
class procedure TDistanceUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDistanceUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDistanceUtil.abRead_instance: TDistanceUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TDistanceUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TDistanceUtil.getInstance: TDistanceUtil;
begin
        Exit(TDistanceUtil.instance);
end;
    

function TDistanceUtil.getDistance(x1: Integer; y1: Integer; x2: Integer; y2: Integer): Integer;
var
  dx: Integer;
  dy: Integer;
begin
        dx := (x1) - (x2);
        dy := (y1) - (y2);
        Exit(Integer(TJava.ToIntegral(Self.mathUtil.sqrt((((dx) * (dx))) + (((dy) * (dy)))))));
end;

function abConstructTDistanceUtil: TObject;
begin
  Result := TDistanceUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDistanceUtil, 'org.allbinary.math.DistanceUtil', @abConstructTDistanceUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDistanceUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.math.DistanceUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

