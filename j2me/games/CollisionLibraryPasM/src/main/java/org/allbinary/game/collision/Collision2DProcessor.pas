// Generated Code Do Not Modify
// package org.allbinary.game.collision
unit Collision2DProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayer, CollisionProcessor;

type
  {AB:TYPES}
  TCollision2DProcessor = class(TCollisionProcessor)
  public
    constructor Create;
        function isCollision(myLayer: TAllBinaryLayer; myLayer2: TAllBinaryLayer): Boolean; override;
  end;

implementation

{AB:CODE}

constructor TCollision2DProcessor.Create;
begin
  inherited Create;
end;
    

function TCollision2DProcessor.isCollision(myLayer: TAllBinaryLayer; myLayer2: TAllBinaryLayer): Boolean;
begin
        if ((((myLayer2.getXP()) >= (myLayer.getX2())) or ((myLayer2.getYP()) >= (myLayer.getY2()))) or ((myLayer2.getX2()) <= (myLayer.getXP()))) or ((myLayer2.getY2()) <= (myLayer.getYP())) then begin
            Exit(False);
        end else begin
            Exit(True);
        end;
end;

function abConstructTCollision2DProcessor: TObject;
begin
  Result := TCollision2DProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCollision2DProcessor, 'org.allbinary.game.collision.Collision2DProcessor', @abConstructTCollision2DProcessor);
  TJava.ClinitRan;
  {AB:END}

end.

