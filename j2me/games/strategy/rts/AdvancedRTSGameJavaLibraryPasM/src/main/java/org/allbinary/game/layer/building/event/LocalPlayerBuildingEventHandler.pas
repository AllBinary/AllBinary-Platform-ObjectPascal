{
 
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer.building.event
unit LocalPlayerBuildingEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TLocalPlayerBuildingEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_eventHandler: TLocalPlayerBuildingEventHandler;
    class function abRead_eventHandler: TLocalPlayerBuildingEventHandler; static;
    class property eventHandler: TLocalPlayerBuildingEventHandler read abRead_eventHandler write abValue_eventHandler;
        constructor Create;
        class function getInstance: TLocalPlayerBuildingEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  BuildingEventListenerInterface, RTSLayerEvent;


{AB:CODE}
class procedure TLocalPlayerBuildingEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_eventHandler := TLocalPlayerBuildingEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLocalPlayerBuildingEventHandler.abRead_eventHandler: TLocalPlayerBuildingEventHandler;
begin
  abInitStatics();
  Result := abValue_eventHandler;
end;

    

constructor TLocalPlayerBuildingEventHandler.Create;
begin
    inherited Create;
end;
    

class function TLocalPlayerBuildingEventHandler.getInstance: TLocalPlayerBuildingEventHandler;
begin
        Exit(TLocalPlayerBuildingEventHandler.eventHandler);
end;
    

// throws Exception
procedure TLocalPlayerBuildingEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  buildingEventListenerInterface_: IBuildingEventListenerInterface;
begin
        buildingEventListenerInterface_ := ((TJava.ToObject(eventListenerInterface_) as IBuildingEventListenerInterface));
        buildingEventListenerInterface_.onBuildingEvent(TRTSLayerEvent(TJava.ToObject(eventObject)));
end;

function abConstructTLocalPlayerBuildingEventHandler: TObject;
begin
  Result := TLocalPlayerBuildingEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLocalPlayerBuildingEventHandler, 'org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler', @abConstructTLocalPlayerBuildingEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLocalPlayerBuildingEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

