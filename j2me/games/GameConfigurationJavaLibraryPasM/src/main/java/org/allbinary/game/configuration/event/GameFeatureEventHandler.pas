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
// package org.allbinary.game.configuration.event
unit GameFeatureEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TGameFeatureEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_gameKeyEventHandler: TGameFeatureEventHandler;
    class function abRead_gameKeyEventHandler: TGameFeatureEventHandler; static;
    class property gameKeyEventHandler: TGameFeatureEventHandler read abRead_gameKeyEventHandler;
        constructor Create;
        class function getInstance: TGameFeatureEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  GameFeatureListenerInterface, GameFeatureEvent;


{AB:CODE}
class procedure TGameFeatureEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_gameKeyEventHandler := TGameFeatureEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameFeatureEventHandler.abRead_gameKeyEventHandler: TGameFeatureEventHandler;
begin
  abInitStatics();
  Result := abValue_gameKeyEventHandler;
end;

    

constructor TGameFeatureEventHandler.Create;
begin
    inherited Create;
end;
    

class function TGameFeatureEventHandler.getInstance: TGameFeatureEventHandler;
begin
        Exit(TGameFeatureEventHandler.gameKeyEventHandler);
end;
    

// throws Exception
procedure TGameFeatureEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  gameFeatureListenerInterface_: IGameFeatureListenerInterface;
begin
        gameFeatureListenerInterface_ := ((TJava.ToObject(eventListenerInterface_) as IGameFeatureListenerInterface));
        gameFeatureListenerInterface_.onGameFeatureChange(TGameFeatureEvent(TJava.ToObject(eventObject)));
end;

function abConstructTGameFeatureEventHandler: TObject;
begin
  Result := TGameFeatureEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameFeatureEventHandler, 'org.allbinary.game.configuration.event.GameFeatureEventHandler', @abConstructTGameFeatureEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameFeatureEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.event.GameFeatureEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

