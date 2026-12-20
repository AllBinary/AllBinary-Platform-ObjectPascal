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
// package org.allbinary.animation
unit ShapeTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ShapeType;

type
  {AB:TYPES}
  TShapeTypeFactory = class(TObject)
  public
    KEY_LINE: string;
    KEY_CIRCLE: string;
    KEY_RECTANGLE: string;
    KEY_RECT: string;
    LINE: TShapeType;
    CIRCLE: TShapeType;
    RECTANGLE: TShapeType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TShapeTypeFactory;
    class function abRead_instance: TShapeTypeFactory; static;
    class property instance: TShapeTypeFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TShapeTypeFactory; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TShapeTypeFactory.InitFields;
begin
  Self.KEY_LINE := 'line';
  Self.KEY_CIRCLE := 'circle';
  Self.KEY_RECTANGLE := 'rectangle';
  Self.KEY_RECT := 'rect';
  
  
  
end;
class procedure TShapeTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TShapeTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TShapeTypeFactory.abRead_instance: TShapeTypeFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TShapeTypeFactory.getInstance: TShapeTypeFactory;
begin
        Exit(TShapeTypeFactory.instance);
end;
    

constructor TShapeTypeFactory.Create;
begin
    inherited Create;
    InitFields;
        Self.LINE := TShapeType.Create(Self.KEY_LINE);
        Self.CIRCLE := TShapeType.Create(Self.KEY_CIRCLE);
        Self.RECTANGLE := TShapeType.Create(Self.KEY_RECTANGLE);
end;

function abConstructTShapeTypeFactory: TObject;
begin
  Result := TShapeTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TShapeTypeFactory, 'org.allbinary.animation.ShapeTypeFactory', @abConstructTShapeTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TShapeTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.ShapeTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

