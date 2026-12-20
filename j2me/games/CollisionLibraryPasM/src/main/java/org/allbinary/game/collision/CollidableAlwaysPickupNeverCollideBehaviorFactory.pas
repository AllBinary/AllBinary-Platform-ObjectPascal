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
unit CollidableAlwaysPickupNeverCollideBehaviorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CollidableAlwaysPickupNeverCollideBehavior, CollidableBaseBehavior, CollidableBaseBehaviorFactory;

type
  {AB:TYPES}
  TCollidableAlwaysPickupNeverCollideBehaviorFactory = class(TCollidableBaseBehaviorFactory)
  public
    instance: TCollidableAlwaysPickupNeverCollideBehavior;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TCollidableAlwaysPickupNeverCollideBehaviorFactory;
    class function abRead_instanceC: TCollidableAlwaysPickupNeverCollideBehaviorFactory; static;
    class property instanceC: TCollidableAlwaysPickupNeverCollideBehaviorFactory read abRead_instanceC;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCollidableAlwaysPickupNeverCollideBehaviorFactory; static;
        function createBehavior: TCollidableBaseBehavior; override;
  end;

implementation

{AB:CODE}

procedure TCollidableAlwaysPickupNeverCollideBehaviorFactory.InitFields;
begin
  Self.instance := TCollidableAlwaysPickupNeverCollideBehavior.Create();
end;
class procedure TCollidableAlwaysPickupNeverCollideBehaviorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TCollidableAlwaysPickupNeverCollideBehaviorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCollidableAlwaysPickupNeverCollideBehaviorFactory.abRead_instanceC: TCollidableAlwaysPickupNeverCollideBehaviorFactory;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TCollidableAlwaysPickupNeverCollideBehaviorFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance: TCollidableAlwaysPickupNeverCollideBehaviorFactory;
begin
        Exit(TCollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC);
end;
    

function TCollidableAlwaysPickupNeverCollideBehaviorFactory.createBehavior: TCollidableBaseBehavior;
begin
        Exit(Self.instance);
end;

function abConstructTCollidableAlwaysPickupNeverCollideBehaviorFactory: TObject;
begin
  Result := TCollidableAlwaysPickupNeverCollideBehaviorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCollidableAlwaysPickupNeverCollideBehaviorFactory, 'org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory', @abConstructTCollidableAlwaysPickupNeverCollideBehaviorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCollidableAlwaysPickupNeverCollideBehaviorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

