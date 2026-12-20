{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer.building.event
unit BuildingEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TBuildingEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_eventHandler: TBuildingEventHandler;
    class function abRead_eventHandler: TBuildingEventHandler; static;
    class property eventHandler: TBuildingEventHandler read abRead_eventHandler write abValue_eventHandler;
        constructor Create;
        class function getInstance: TBuildingEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  BuildingEventListenerInterface, RTSLayerEvent;


{AB:CODE}
class procedure TBuildingEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_eventHandler := TBuildingEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBuildingEventHandler.abRead_eventHandler: TBuildingEventHandler;
begin
  abInitStatics();
  Result := abValue_eventHandler;
end;

    

constructor TBuildingEventHandler.Create;
begin
    inherited Create;
end;
    

class function TBuildingEventHandler.getInstance: TBuildingEventHandler;
begin
        Exit(TBuildingEventHandler.eventHandler);
end;
    

// throws Exception
procedure TBuildingEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  buildingEventListenerInterface_: IBuildingEventListenerInterface;
begin
        buildingEventListenerInterface_ := ((TJava.ToObject(eventListenerInterface_) as IBuildingEventListenerInterface));
        buildingEventListenerInterface_.onBuildingEvent(TRTSLayerEvent(TJava.ToObject(eventObject)));
end;

function abConstructTBuildingEventHandler: TObject;
begin
  Result := TBuildingEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBuildingEventHandler, 'org.allbinary.game.layer.building.event.BuildingEventHandler', @abConstructTBuildingEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBuildingEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.building.event.BuildingEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

