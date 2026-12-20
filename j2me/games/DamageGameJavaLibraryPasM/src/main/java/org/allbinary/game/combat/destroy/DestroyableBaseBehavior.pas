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
// package org.allbinary.game.combat.destroy
unit DestroyableBaseBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DestroyableInterface, NamedInterface;

type
  {AB:TYPES}
  TDestroyableBaseBehavior = class(TInterfacedObject, IDestroyableInterface, INamedInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDestroyableBaseBehavior;
    class function abRead_instance: TDestroyableBaseBehavior; static;
    class property instance: TDestroyableBaseBehavior read abRead_instance;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TDestroyableBaseBehavior; static;
        function getName: string; virtual;
        function isDestroyed: Boolean; virtual;
        procedure setDestroyed(destroyed: Boolean); virtual;
  end;

implementation
uses
  CommonStrings;


{AB:CODE}
class procedure TDestroyableBaseBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDestroyableBaseBehavior.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDestroyableBaseBehavior.abRead_instance: TDestroyableBaseBehavior;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TDestroyableBaseBehavior.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TDestroyableBaseBehavior.Create;
begin
  inherited Create;
end;
    

class function TDestroyableBaseBehavior.getInstance: TDestroyableBaseBehavior;
begin
        Exit(TDestroyableBaseBehavior.instance);
end;
    

function TDestroyableBaseBehavior.getName: string;
begin
        Exit(TJava.BinaryName(Self.ClassType));
end;
    

// throws Exception
function TDestroyableBaseBehavior.isDestroyed: Boolean;
begin
        raise SysUtils.Exception.Create(TCommonStrings.getInstance().NOT_IMPLEMENTED);
end;
    

procedure TDestroyableBaseBehavior.setDestroyed(destroyed: Boolean);
begin
end;

function abConstructTDestroyableBaseBehavior: TObject;
begin
  Result := TDestroyableBaseBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDestroyableBaseBehavior, 'org.allbinary.game.combat.destroy.DestroyableBaseBehavior', @abConstructTDestroyableBaseBehavior);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDestroyableBaseBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.combat.destroy.DestroyableBaseBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

