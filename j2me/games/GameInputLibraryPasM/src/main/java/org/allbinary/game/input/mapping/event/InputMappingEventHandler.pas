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
// package org.allbinary.game.input.mapping.event
unit InputMappingEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler;

type
  {AB:TYPES}
  TInputMappingEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_gameKeyEventHandler: TInputMappingEventHandler;
    class function abRead_gameKeyEventHandler: TInputMappingEventHandler; static;
    class property gameKeyEventHandler: TInputMappingEventHandler read abRead_gameKeyEventHandler;
        constructor Create;
        class function getInstance: TInputMappingEventHandler; static;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  InputMappingEventListenerInterface, InputMappingEvent;


{AB:CODE}
class procedure TInputMappingEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_gameKeyEventHandler := TInputMappingEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TInputMappingEventHandler.abRead_gameKeyEventHandler: TInputMappingEventHandler;
begin
  abInitStatics();
  Result := abValue_gameKeyEventHandler;
end;

    

constructor TInputMappingEventHandler.Create;
begin
    inherited Create;
end;
    

class function TInputMappingEventHandler.getInstance: TInputMappingEventHandler;
begin
        Exit(TInputMappingEventHandler.gameKeyEventHandler);
end;
    

// throws Exception
procedure TInputMappingEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  inputMappingEventListenerInterface_: IInputMappingEventListenerInterface;
begin
        inputMappingEventListenerInterface_ := (TJava.ToObject(eventListenerInterface_) as IInputMappingEventListenerInterface);
        inputMappingEventListenerInterface_.onInputMappingEvent(TInputMappingEvent(TJava.ToObject(eventObject)));
end;

function abConstructTInputMappingEventHandler: TObject;
begin
  Result := TInputMappingEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TInputMappingEventHandler, 'org.allbinary.game.input.mapping.event.InputMappingEventHandler', @abConstructTInputMappingEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TInputMappingEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.mapping.event.InputMappingEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

