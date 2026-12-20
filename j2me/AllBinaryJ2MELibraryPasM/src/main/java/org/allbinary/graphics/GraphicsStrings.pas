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
// package org.allbinary.graphics
unit GraphicsStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGraphicsStrings = class(TObject)
  public
    ANIMATION: string;
    ANGLE: string;
    MOVEMENT_ANGLE: string;
    ROTATION: string;
    OPACITY: string;
    HTML: string;
    WIDTH: string;
    HEIGHT: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGraphicsStrings;
    class function abRead_instance: TGraphicsStrings; static;
    class property instance: TGraphicsStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGraphicsStrings; static;
  end;

implementation

{AB:CODE}

procedure TGraphicsStrings.InitFields;
begin
  Self.ANIMATION := 'animation';
  Self.ANGLE := 'angle';
  Self.MOVEMENT_ANGLE := 'movement_angle';
  Self.ROTATION := 'rotation';
  Self.OPACITY := 'opacity';
  Self.HTML := 'HTML';
  Self.WIDTH := 'width';
  Self.HEIGHT := 'height';
end;
class procedure TGraphicsStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGraphicsStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGraphicsStrings.abRead_instance: TGraphicsStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGraphicsStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGraphicsStrings.getInstance: TGraphicsStrings;
begin
        Exit(TGraphicsStrings.instance);
end;

function abConstructTGraphicsStrings: TObject;
begin
  Result := TGraphicsStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGraphicsStrings, 'org.allbinary.graphics.GraphicsStrings', @abConstructTGraphicsStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGraphicsStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.GraphicsStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

