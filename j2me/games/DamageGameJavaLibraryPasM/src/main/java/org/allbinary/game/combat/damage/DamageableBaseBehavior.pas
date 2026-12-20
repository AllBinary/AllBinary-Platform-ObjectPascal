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
unit DamageableBaseBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DamageableInterface, NamedInterface;

type
  {AB:TYPES}
  TDamageableBaseBehavior = class(TInterfacedObject, IDamageableInterface, INamedInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDamageableBaseBehavior;
    class function abRead_instance: TDamageableBaseBehavior; static;
    class property instance: TDamageableBaseBehavior read abRead_instance;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TDamageableBaseBehavior; static;
        function getName: string; virtual;
        procedure damage(damage: Integer; damageType: Integer); virtual;
        function getDamage(damageType: Integer): Integer; virtual;
  end;

implementation

{AB:CODE}
class procedure TDamageableBaseBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDamageableBaseBehavior.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDamageableBaseBehavior.abRead_instance: TDamageableBaseBehavior;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TDamageableBaseBehavior.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TDamageableBaseBehavior.Create;
begin
  inherited Create;
end;
    

class function TDamageableBaseBehavior.getInstance: TDamageableBaseBehavior;
begin
        Exit(TDamageableBaseBehavior.instance);
end;
    

function TDamageableBaseBehavior.getName: string;
begin
        Exit(TJava.BinaryName(Self.ClassType));
end;
    

// throws Exception
procedure TDamageableBaseBehavior.damage(damage: Integer; damageType: Integer);
begin
end;
    

// throws Exception
function TDamageableBaseBehavior.getDamage(damageType: Integer): Integer;
begin
        Exit(6000);
end;

function abConstructTDamageableBaseBehavior: TObject;
begin
  Result := TDamageableBaseBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDamageableBaseBehavior, 'org.allbinary.game.combat.damage.DamageableBaseBehavior', @abConstructTDamageableBaseBehavior);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDamageableBaseBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.combat.damage.DamageableBaseBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

