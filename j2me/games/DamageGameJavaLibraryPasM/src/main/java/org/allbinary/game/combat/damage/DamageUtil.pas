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
// package org.allbinary.game.combat.damage
unit DamageUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CollidableCompositeLayer, LogUtil, DamageableInterface;

type
  {AB:TYPES}
  TDamageUtil = class(TObject)
  public
    logUtil: TLogUtil;
    COLLIDE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDamageUtil;
    class function abRead_instance: TDamageUtil; static;
    class property instance: TDamageUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TDamageUtil; static;
        constructor Create;
        procedure process(damageableInterface_: IDamageableInterface; damageableInterface2: IDamageableInterface); virtual;
        procedure debugDamage(collidableInterfaceCompositeInterface1: TCollidableCompositeLayer; collidableInterfaceCompositeInterface: TCollidableCompositeLayer); virtual;
  end;

implementation
uses
  CollidableDestroyableDamageableLayer, StringMaker;


{AB:CODE}

procedure TDamageUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.COLLIDE := 'collide';
end;
class procedure TDamageUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDamageUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDamageUtil.abRead_instance: TDamageUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TDamageUtil.getInstance: TDamageUtil;
begin
        Exit(TDamageUtil.instance);
end;
    

constructor TDamageUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

// throws Exception
procedure TDamageUtil.process(damageableInterface_: IDamageableInterface; damageableInterface2: IDamageableInterface);
begin
        damageableInterface_.damage(damageableInterface2.getDamage(0), 0);
end;
    

// throws Exception
procedure TDamageUtil.debugDamage(collidableInterfaceCompositeInterface1: TCollidableCompositeLayer; collidableInterfaceCompositeInterface: TCollidableCompositeLayer);
var
  collidableDestroyableDamageableLayer_: TCollidableDestroyableDamageableLayer;
  damage: Integer;
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        collidableDestroyableDamageableLayer_ := TCollidableDestroyableDamageableLayer(TJava.ToObject(collidableInterfaceCompositeInterface));
        damage := collidableDestroyableDamageableLayer_.getDamage(0);
        if (damage) > (20000) then begin
            stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
            stringBuffer.append('Collision ');
            stringBuffer.append(collidableInterfaceCompositeInterface1.toString());
            stringBuffer.append(' with: ');
            stringBuffer.append(collidableInterfaceCompositeInterface.toString());
            stringBuffer.append(' damage: ');
            stringBuffer.appendint(damage);
            Self.logUtil.putF(stringBuffer.toString(), TJava.Box(collidableInterfaceCompositeInterface1), Self.COLLIDE);
        end;
    finally
        stringBuffer.Free;
    end;
end;

function abConstructTDamageUtil: TObject;
begin
  Result := TDamageUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDamageUtil, 'org.allbinary.game.combat.damage.DamageUtil', @abConstructTDamageUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDamageUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.combat.damage.DamageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

