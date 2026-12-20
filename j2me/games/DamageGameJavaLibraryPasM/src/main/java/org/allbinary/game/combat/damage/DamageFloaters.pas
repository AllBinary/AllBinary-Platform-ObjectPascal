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
unit DamageFloaters;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Paintable;

type
  {AB:TYPES}
  TDamageFloaters = class(TPaintable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TDamageFloaters;
    class function abRead_SINGLETON: TDamageFloaters; static;
    class property SINGLETON: TDamageFloaters read abRead_SINGLETON;
    constructor Create;
        class function getInstance: TDamageFloaters; static;
        procedure add(damage: Integer); virtual;
  end;

implementation

{AB:CODE}
class procedure TDamageFloaters.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TDamageFloaters.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDamageFloaters.abRead_SINGLETON: TDamageFloaters;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TDamageFloaters.Create;
begin
  inherited Create;
end;
    

class function TDamageFloaters.getInstance: TDamageFloaters;
begin
        Exit(TDamageFloaters.SINGLETON);
end;
    

procedure TDamageFloaters.add(damage: Integer);
begin
end;

function abConstructTDamageFloaters: TObject;
begin
  Result := TDamageFloaters.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDamageFloaters, 'org.allbinary.game.combat.damage.DamageFloaters', @abConstructTDamageFloaters);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDamageFloaters.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.combat.damage.DamageFloaters', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

