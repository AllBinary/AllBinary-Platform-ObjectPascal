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
// package org.allbinary.game.combat.destroy.event
unit DestroyEventCircularStaticPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryGameCanvas, AllBinaryLayer, AllBinaryEventCircularPool, DestroyedEvent;

type
  {AB:TYPES}
  TDestroyEventCircularStaticPool = class(TObject)
  public
    EVENT_POOL: TAllBinaryEventCircularPool;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDestroyEventCircularStaticPool;
    class function abRead_instance: TDestroyEventCircularStaticPool; static;
    class property instance: TDestroyEventCircularStaticPool read abRead_instance;
    procedure InitFields;
        class function getInstance: TDestroyEventCircularStaticPool; static;
        constructor Create;
        procedure init(combatGameCanvas: TAllBinaryGameCanvas); virtual;
        function getInstanceForLayer(layerInterface: TAllBinaryLayer): TDestroyedEvent; virtual;
  end;

implementation
uses
  DestroyEventFactory;


{AB:CODE}

procedure TDestroyEventCircularStaticPool.InitFields;
begin
  Self.EVENT_POOL := TAllBinaryEventCircularPool.Create(20);
end;
class procedure TDestroyEventCircularStaticPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDestroyEventCircularStaticPool.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDestroyEventCircularStaticPool.abRead_instance: TDestroyEventCircularStaticPool;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TDestroyEventCircularStaticPool.getInstance: TDestroyEventCircularStaticPool;
begin
        Exit(TDestroyEventCircularStaticPool.instance);
end;
    

constructor TDestroyEventCircularStaticPool.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TDestroyEventCircularStaticPool.init(combatGameCanvas: TAllBinaryGameCanvas);
begin
        Self.EVENT_POOL.initAllBinaryEventCircularPool(TDestroyEventFactory.Create(combatGameCanvas));
end;
    

// throws Exception
function TDestroyEventCircularStaticPool.getInstanceForLayer(layerInterface: TAllBinaryLayer): TDestroyedEvent;
var
  destroyedEvent_: TDestroyedEvent;
begin
        destroyedEvent_ := TDestroyedEvent(TJava.ToObject(Self.EVENT_POOL.getNextInstance()));
        destroyedEvent_.setLayerInterfaceForCircularStaticPool(layerInterface);
        Exit(destroyedEvent_);
end;

function abConstructTDestroyEventCircularStaticPool: TObject;
begin
  Result := TDestroyEventCircularStaticPool.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDestroyEventCircularStaticPool, 'org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool', @abConstructTDestroyEventCircularStaticPool);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDestroyEventCircularStaticPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

