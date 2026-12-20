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
unit PositionStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPositionStrings = class(TObject)
  public
    X: string;
    Y: string;
    X_LABEL: string;
    Y_LABEL: string;
    Z_LABEL: string;
    DX_LABEL: string;
    DY_LABEL: string;
    DZ_LABEL: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPositionStrings;
    class function abRead_instance: TPositionStrings; static;
    class property instance: TPositionStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPositionStrings; static;
  end;

implementation
uses
  JsType, JsMethod, JsProperty;


{AB:CODE}

procedure TPositionStrings.InitFields;
begin
  Self.X := 'x';
  Self.Y := 'y';
  Self.X_LABEL := 'x: ';
  Self.Y_LABEL := 'y: ';
  Self.Z_LABEL := 'z: ';
  Self.DX_LABEL := 'dx: ';
  Self.DY_LABEL := 'dy: ';
  Self.DZ_LABEL := 'dz: ';
end;
class procedure TPositionStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPositionStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPositionStrings.abRead_instance: TPositionStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPositionStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPositionStrings.getInstance: TPositionStrings;
begin
        Exit(TPositionStrings.instance);
end;

function abConstructTPositionStrings: TObject;
begin
  Result := TPositionStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPositionStrings, 'org.allbinary.math.PositionStrings', @abConstructTPositionStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPositionStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.math.PositionStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

