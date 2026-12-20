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
unit LinePathRelativeAnimation;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, GPoint, ABLayer, LinePathAnimation;

type
  {AB:TYPES}
  TLinePathRelativeAnimation = class(TLinePathAnimation)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TLinePathRelativeAnimation;
    class function abRead_instanceC: TLinePathRelativeAnimation; static;
    class property instanceC: TLinePathRelativeAnimation read abRead_instanceC;
    constructor Create;
        class function getInstance: TLinePathAnimation; static;
        procedure paint(graphics_: TGraphics; point: TGPoint; nextPoint: TGPoint; tiledLayer: TABLayer); overload; override;
  end;

implementation

{AB:CODE}
class procedure TLinePathRelativeAnimation.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TLinePathRelativeAnimation.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLinePathRelativeAnimation.abRead_instanceC: TLinePathRelativeAnimation;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TLinePathRelativeAnimation.Create;
begin
  inherited Create;
end;
    

class function TLinePathRelativeAnimation.getInstance: TLinePathAnimation;
begin
        Exit(TLinePathRelativeAnimation.instanceC);
end;
    

procedure TLinePathRelativeAnimation.paint(graphics_: TGraphics; point: TGPoint; nextPoint: TGPoint; tiledLayer: TABLayer);
begin
        graphics_.drawLine((nextPoint.getX()) - (tiledLayer.getXP()), (nextPoint.getY()) - (tiledLayer.getYP()), (point.getX()) - (tiledLayer.getXP()), (point.getY()) - (tiledLayer.getYP()));
end;

function abConstructTLinePathRelativeAnimation: TObject;
begin
  Result := TLinePathRelativeAnimation.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLinePathRelativeAnimation, 'org.allbinary.game.layer.LinePathRelativeAnimation', @abConstructTLinePathRelativeAnimation);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLinePathRelativeAnimation.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.LinePathRelativeAnimation', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

