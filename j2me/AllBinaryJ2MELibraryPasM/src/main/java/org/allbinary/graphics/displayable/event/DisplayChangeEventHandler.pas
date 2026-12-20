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
// package org.allbinary.graphics.displayable.event
unit DisplayChangeEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TDisplayChangeEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TDisplayChangeEventHandler;
    class function abRead_SINGLETON: TDisplayChangeEventHandler; static;
    class property SINGLETON: TDisplayChangeEventHandler read abRead_SINGLETON;
        class function getInstance: TDisplayChangeEventHandler; static;
        constructor Create;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  DisplayChangeEventListener, DisplayChangeEvent;


{AB:CODE}
class procedure TDisplayChangeEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TDisplayChangeEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDisplayChangeEventHandler.abRead_SINGLETON: TDisplayChangeEventHandler;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TDisplayChangeEventHandler.getInstance: TDisplayChangeEventHandler;
begin
        Exit(TDisplayChangeEventHandler.SINGLETON);
end;
    

constructor TDisplayChangeEventHandler.Create;
begin
    inherited Create;
end;
    

// throws Exception
procedure TDisplayChangeEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  displayChangeEventListener_: IDisplayChangeEventListener;
begin
        displayChangeEventListener_ := ((TJava.ToObject(eventListenerInterface_) as IDisplayChangeEventListener));
        displayChangeEventListener_.onDisplayChangeEvent(TDisplayChangeEvent(TJava.ToObject(eventObject)));
end;

function abConstructTDisplayChangeEventHandler: TObject;
begin
  Result := TDisplayChangeEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDisplayChangeEventHandler, 'org.allbinary.graphics.displayable.event.DisplayChangeEventHandler', @abConstructTDisplayChangeEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDisplayChangeEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

