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
// package org.allbinary.game.combat
unit CombatBaseBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DamageableBaseBehavior, DestroyableBaseBehavior;

type
  {AB:TYPES}
  TCombatBaseBehavior = class(TObject)
  public
    damageableBaseBehavior: TDamageableBaseBehavior;
    destroyableBaseBehavior: TDestroyableBaseBehavior;
    readyForExplosion: Boolean;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_COMBAT_BEHAVIOR: TCombatBaseBehavior;
    class function abRead_NULL_COMBAT_BEHAVIOR: TCombatBaseBehavior; static;
    class property NULL_COMBAT_BEHAVIOR: TCombatBaseBehavior read abRead_NULL_COMBAT_BEHAVIOR;
    procedure InitFields;
        constructor Create(damageableBaseBehavior_: TDamageableBaseBehavior; destroyableBaseBehavior_: TDestroyableBaseBehavior);
        function getDamageableBaseBehavior: TDamageableBaseBehavior; virtual;
        function getDestroyableBaseBehavior: TDestroyableBaseBehavior; virtual;
        function isReadyForExplosion: Boolean;
        procedure setReadyForExplosion(readyForExplosion: Boolean);
  end;

implementation

{AB:CODE}

procedure TCombatBaseBehavior.InitFields;
begin
  
  
  
end;
class procedure TCombatBaseBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_COMBAT_BEHAVIOR := TCombatBaseBehavior.Create(TDamageableBaseBehavior.getInstance(), TDestroyableBaseBehavior.getInstance());
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCombatBaseBehavior.abRead_NULL_COMBAT_BEHAVIOR: TCombatBaseBehavior;
begin
  abInitStatics();
  Result := abValue_NULL_COMBAT_BEHAVIOR;
end;

    

constructor TCombatBaseBehavior.Create(damageableBaseBehavior_: TDamageableBaseBehavior; destroyableBaseBehavior_: TDestroyableBaseBehavior);
begin
    inherited Create;
    InitFields;
        Self.damageableBaseBehavior := damageableBaseBehavior_;
        Self.destroyableBaseBehavior := destroyableBaseBehavior_;
end;
    

function TCombatBaseBehavior.getDamageableBaseBehavior: TDamageableBaseBehavior;
begin
        Exit(Self.damageableBaseBehavior);
end;
    

function TCombatBaseBehavior.getDestroyableBaseBehavior: TDestroyableBaseBehavior;
begin
        Exit(Self.destroyableBaseBehavior);
end;
    

function TCombatBaseBehavior.isReadyForExplosion: Boolean;
begin
        Exit(Self.readyForExplosion);
end;
    

procedure TCombatBaseBehavior.setReadyForExplosion(readyForExplosion: Boolean);
begin
        Self.readyForExplosion := readyForExplosion;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCombatBaseBehavior, 'org.allbinary.game.combat.CombatBaseBehavior', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCombatBaseBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.combat.CombatBaseBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

