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
// package org.allbinary.game.terrain
unit TerrainEventCircularStaticPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventCircularPool, TerrainEvent, BasicTerrainInfo;

type
  {AB:TYPES}
  TTerrainEventCircularStaticPool = class(TObject)
  public
    EVENT_POOL: TAllBinaryEventCircularPool;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTerrainEventCircularStaticPool;
    class function abRead_instance: TTerrainEventCircularStaticPool; static;
    class property instance: TTerrainEventCircularStaticPool read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TTerrainEventCircularStaticPool; static;
        procedure init; virtual;
        function getNext(basicTerrainInfo_: TBasicTerrainInfo): TTerrainEvent; virtual;
  end;

implementation
uses
  TerrainEventFactory;


{AB:CODE}

procedure TTerrainEventCircularStaticPool.InitFields;
begin
  Self.EVENT_POOL := TAllBinaryEventCircularPool.Create(20);
end;
class procedure TTerrainEventCircularStaticPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTerrainEventCircularStaticPool.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTerrainEventCircularStaticPool.abRead_instance: TTerrainEventCircularStaticPool;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TTerrainEventCircularStaticPool.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TTerrainEventCircularStaticPool.getInstance: TTerrainEventCircularStaticPool;
begin
        Exit(TTerrainEventCircularStaticPool.instance);
end;
    

procedure TTerrainEventCircularStaticPool.init;
begin
        Self.EVENT_POOL.initAllBinaryEventCircularPool(TTerrainEventFactory.Create());
end;
    

// throws Exception
function TTerrainEventCircularStaticPool.getNext(basicTerrainInfo_: TBasicTerrainInfo): TTerrainEvent;
var
  trackingEvent: TTerrainEvent;
begin
    TJava.MonitorEnter(Self);
    try
        trackingEvent := TTerrainEvent(TJava.ToObject(Self.EVENT_POOL.getNextInstance()));
        trackingEvent.setBasicTerrainInfoForCircularStaticPool(basicTerrainInfo_);
        Exit(trackingEvent);
    finally
    TJava.MonitorExit(Self);
    end;
end;

function abConstructTTerrainEventCircularStaticPool: TObject;
begin
  Result := TTerrainEventCircularStaticPool.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTerrainEventCircularStaticPool, 'org.allbinary.game.terrain.TerrainEventCircularStaticPool', @abConstructTTerrainEventCircularStaticPool);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTerrainEventCircularStaticPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.terrain.TerrainEventCircularStaticPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

