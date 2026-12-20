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
// package org.allbinary.game.collision
unit CollisionTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CollisionType;

type
  {AB:TYPES}
  TCollisionTypeFactory = class(TObject)
  public
    NONE: TCollisionType;
    DAMAGE: TCollisionType;
    PICKUP: TCollisionType;
    COLLISION: TCollisionType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TCollisionTypeFactory;
    class function abRead_SINGLETON: TCollisionTypeFactory; static;
    class property SINGLETON: TCollisionTypeFactory read abRead_SINGLETON write abValue_SINGLETON;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCollisionTypeFactory; static;
  end;

implementation

{AB:CODE}

procedure TCollisionTypeFactory.InitFields;
begin
  Self.NONE := TCollisionType.Create('None');
  Self.DAMAGE := TCollisionType.Create('Damage');
  Self.PICKUP := TCollisionType.Create('Pickup');
  Self.COLLISION := TCollisionType.Create('Collision');
end;
class procedure TCollisionTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TCollisionTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCollisionTypeFactory.abRead_SINGLETON: TCollisionTypeFactory;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TCollisionTypeFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCollisionTypeFactory.getInstance: TCollisionTypeFactory;
begin
        Exit(TCollisionTypeFactory.SINGLETON);
end;

function abConstructTCollisionTypeFactory: TObject;
begin
  Result := TCollisionTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCollisionTypeFactory, 'org.allbinary.game.collision.CollisionTypeFactory', @abConstructTCollisionTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCollisionTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.collision.CollisionTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

