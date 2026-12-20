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
// package org.allbinary.physics.movement
unit NoMovementFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Movement;

type
  {AB:TYPES}
  TNoMovementFactory = class(TObject)
  public
    movement: TMovement;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNoMovementFactory;
    class function abRead_instance: TNoMovementFactory; static;
    class property instance: TNoMovementFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TNoMovementFactory; static;
        function getMovmentInstance: TMovement;
  end;

implementation

{AB:CODE}

procedure TNoMovementFactory.InitFields;
begin
  Self.movement := TMovement.Create();
end;
class procedure TNoMovementFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNoMovementFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoMovementFactory.abRead_instance: TNoMovementFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TNoMovementFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TNoMovementFactory.getInstance: TNoMovementFactory;
begin
        Exit(TNoMovementFactory.instance);
end;
    

function TNoMovementFactory.getMovmentInstance: TMovement;
begin
        Exit(Self.movement);
end;

function abConstructTNoMovementFactory: TObject;
begin
  Result := TNoMovementFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoMovementFactory, 'org.allbinary.physics.movement.NoMovementFactory', @abConstructTNoMovementFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoMovementFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.physics.movement.NoMovementFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

