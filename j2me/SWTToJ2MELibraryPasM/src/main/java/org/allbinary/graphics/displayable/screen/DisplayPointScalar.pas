{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
unit DisplayPointScalar;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GPoint;

type
  {AB:TYPES}
  TDisplayPointScalar = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDisplayPointScalar;
    class function abRead_instance: TDisplayPointScalar; static;
    class property instance: TDisplayPointScalar read abRead_instance;
        class function getInstance: TDisplayPointScalar; static;
        constructor Create;
        function processX(value: Integer): Integer; virtual;
        function processY(value: Integer): Integer; virtual;
        function process(point: TGPoint): TGPoint; virtual;
  end;

implementation
uses
  PointFactory, Rectangle, DisplayInfoSingleton;


{AB:CODE}
class procedure TDisplayPointScalar.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDisplayPointScalar.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDisplayPointScalar.abRead_instance: TDisplayPointScalar;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TDisplayPointScalar.getInstance: TDisplayPointScalar;
begin
        Exit(TDisplayPointScalar.instance);
end;
    

constructor TDisplayPointScalar.Create;
begin
    inherited Create;
end;
    

function TDisplayPointScalar.processX(value: Integer): Integer;
begin
        Exit(value);
end;
    

function TDisplayPointScalar.processY(value: Integer): Integer;
begin
        Exit(value);
end;
    

function TDisplayPointScalar.process(point: TGPoint): TGPoint;
begin
        Exit(point);
end;

function abConstructTDisplayPointScalar: TObject;
begin
  Result := TDisplayPointScalar.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDisplayPointScalar, 'org.allbinary.graphics.displayable.screen.DisplayPointScalar', @abConstructTDisplayPointScalar);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDisplayPointScalar.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.screen.DisplayPointScalar', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

