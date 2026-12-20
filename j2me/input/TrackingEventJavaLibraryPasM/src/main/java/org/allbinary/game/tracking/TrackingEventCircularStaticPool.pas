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
// package org.allbinary.game.tracking
unit TrackingEventCircularStaticPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayer, AllBinaryEventCircularPool, TrackingEvent;

type
  {AB:TYPES}
  TTrackingEventCircularStaticPool = class(TObject)
  public
    EVENT_POOL: TAllBinaryEventCircularPool;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTrackingEventCircularStaticPool;
    class function abRead_instance: TTrackingEventCircularStaticPool; static;
    class property instance: TTrackingEventCircularStaticPool read abRead_instance write abValue_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TTrackingEventCircularStaticPool; static;
        procedure init; virtual;
        function getNextInstance(layerInterface: TAllBinaryLayer): TTrackingEvent; virtual;
  end;

implementation
uses
  TrackingEventFactory;


{AB:CODE}

procedure TTrackingEventCircularStaticPool.InitFields;
begin
  Self.EVENT_POOL := TAllBinaryEventCircularPool.Create(20);
end;
class procedure TTrackingEventCircularStaticPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTrackingEventCircularStaticPool.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTrackingEventCircularStaticPool.abRead_instance: TTrackingEventCircularStaticPool;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TTrackingEventCircularStaticPool.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TTrackingEventCircularStaticPool.getInstance: TTrackingEventCircularStaticPool;
begin
        Exit(TTrackingEventCircularStaticPool.instance);
end;
    

procedure TTrackingEventCircularStaticPool.init;
begin
        Self.EVENT_POOL.initAllBinaryEventCircularPool(TTrackingEventFactory.Create());
end;
    

// throws Exception
function TTrackingEventCircularStaticPool.getNextInstance(layerInterface: TAllBinaryLayer): TTrackingEvent;
var
  trackingEvent_: TTrackingEvent;
begin
    TJava.MonitorEnter(Self);
    try
        trackingEvent_ := TTrackingEvent(TJava.ToObject(Self.EVENT_POOL.getNextInstance()));
        trackingEvent_.setLayerInterfaceForCircularStaticPool(layerInterface);
        Exit(trackingEvent_);
    finally
    TJava.MonitorExit(Self);
    end;
end;

function abConstructTTrackingEventCircularStaticPool: TObject;
begin
  Result := TTrackingEventCircularStaticPool.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTrackingEventCircularStaticPool, 'org.allbinary.game.tracking.TrackingEventCircularStaticPool', @abConstructTTrackingEventCircularStaticPool);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTrackingEventCircularStaticPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.tracking.TrackingEventCircularStaticPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

