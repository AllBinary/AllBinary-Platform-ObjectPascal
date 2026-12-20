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
// package org.allbinary.layer.event
unit ScrollMapEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TScrollMapEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TScrollMapEventHandler;
    class function abRead_SINGLETON: TScrollMapEventHandler; static;
    class property SINGLETON: TScrollMapEventHandler read abRead_SINGLETON write abValue_SINGLETON;
        constructor Create;
        class function getInstance: TScrollMapEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  ScrollMapEventListenerInterface, ScrollMapEvent;


{AB:CODE}
class procedure TScrollMapEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TScrollMapEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TScrollMapEventHandler.abRead_SINGLETON: TScrollMapEventHandler;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TScrollMapEventHandler.Create;
begin
    inherited Create;
end;
    

class function TScrollMapEventHandler.getInstance: TScrollMapEventHandler;
begin
        Exit(TScrollMapEventHandler.SINGLETON);
end;
    

// throws Exception
procedure TScrollMapEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  scrollMapEventListenerInterface_: IScrollMapEventListenerInterface;
begin
        scrollMapEventListenerInterface_ := ((TJava.ToObject(eventListenerInterface_) as IScrollMapEventListenerInterface));
        scrollMapEventListenerInterface_.onMoveEvent(TScrollMapEvent(TJava.ToObject(eventObject)));
end;

function abConstructTScrollMapEventHandler: TObject;
begin
  Result := TScrollMapEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScrollMapEventHandler, 'org.allbinary.layer.event.ScrollMapEventHandler', @abConstructTScrollMapEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TScrollMapEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.layer.event.ScrollMapEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

