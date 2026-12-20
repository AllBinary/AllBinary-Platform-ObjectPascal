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
// package org.allbinary.graphics.color
unit BasicColorSetUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, BasicColor;

type
  {AB:TYPES}
  TBasicColorSetUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TBasicColorSetUtil;
    class function abRead_instance: TBasicColorSetUtil; static;
    class property instance: TBasicColorSetUtil read abRead_instance;
        class function getInstance: TBasicColorSetUtil; static;
        constructor Create;
        procedure setBasicColorP(graphics_: TGraphics; basicColor_: TBasicColor); virtual;
        procedure setBasicColorP3(graphics_: TGraphics; basicColor_: TBasicColor; value: Integer); virtual;
  end;

implementation

{AB:CODE}
class procedure TBasicColorSetUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TBasicColorSetUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicColorSetUtil.abRead_instance: TBasicColorSetUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TBasicColorSetUtil.getInstance: TBasicColorSetUtil;
begin
        Exit(TBasicColorSetUtil.instance);
end;
    

constructor TBasicColorSetUtil.Create;
begin
    inherited Create;
end;
    

procedure TBasicColorSetUtil.setBasicColorP(graphics_: TGraphics; basicColor_: TBasicColor);
begin
        graphics_.setColor(basicColor_.intValue());
end;
    

procedure TBasicColorSetUtil.setBasicColorP3(graphics_: TGraphics; basicColor_: TBasicColor; value: Integer);
begin
        graphics_.setColor(value);
end;

function abConstructTBasicColorSetUtil: TObject;
begin
  Result := TBasicColorSetUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicColorSetUtil, 'org.allbinary.graphics.color.BasicColorSetUtil', @abConstructTBasicColorSetUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicColorSetUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.color.BasicColorSetUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

