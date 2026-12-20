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
// package org.allbinary.game.layer
unit LinePathAnimation;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, GPoint, ABLayer;

type
  {AB:TYPES}
  TLinePathAnimation = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLinePathAnimation;
    class function abRead_instance: TLinePathAnimation; static;
    class property instance: TLinePathAnimation read abRead_instance;
    constructor Create;
        class function getInstance: TLinePathAnimation; static;
        procedure paint(graphics_: TGraphics; point: TGPoint; nextPoint: TGPoint; tiledLayer: TABLayer); virtual;
  end;

implementation

{AB:CODE}
class procedure TLinePathAnimation.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLinePathAnimation.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLinePathAnimation.abRead_instance: TLinePathAnimation;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLinePathAnimation.Create;
begin
  inherited Create;
end;
    

class function TLinePathAnimation.getInstance: TLinePathAnimation;
begin
        Exit(TLinePathAnimation.instance);
end;
    

procedure TLinePathAnimation.paint(graphics_: TGraphics; point: TGPoint; nextPoint: TGPoint; tiledLayer: TABLayer);
begin
        graphics_.drawLine(nextPoint.getX(), nextPoint.getY(), point.getX(), point.getY());
end;

function abConstructTLinePathAnimation: TObject;
begin
  Result := TLinePathAnimation.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLinePathAnimation, 'org.allbinary.game.layer.LinePathAnimation', @abConstructTLinePathAnimation);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLinePathAnimation.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.LinePathAnimation', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

