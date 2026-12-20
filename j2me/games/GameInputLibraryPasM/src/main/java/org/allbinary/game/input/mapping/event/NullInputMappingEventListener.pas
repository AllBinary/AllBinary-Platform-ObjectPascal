{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping.event
unit NullInputMappingEventListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, InputMappingEvent, InputMappingEventListenerInterface, EventListenerInterface;

type
  {AB:TYPES}
  TNullInputMappingEventListener = class(TInterfacedObject, IInputMappingEventListenerInterface, IEventListenerInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_INPUT_MAPPING_EVENT_LISTENER: TNullInputMappingEventListener;
    class function abRead_NULL_INPUT_MAPPING_EVENT_LISTENER: TNullInputMappingEventListener; static;
    class property NULL_INPUT_MAPPING_EVENT_LISTENER: TNullInputMappingEventListener read abRead_NULL_INPUT_MAPPING_EVENT_LISTENER;
    function JavaObject: TObject;
    constructor Create;
        procedure onInputMappingEvent(inputMappingEvent_: TInputMappingEvent); virtual;
        procedure onEvent(eventObject: TAllBinaryEventObject); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullInputMappingEventListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_INPUT_MAPPING_EVENT_LISTENER := TNullInputMappingEventListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullInputMappingEventListener.abRead_NULL_INPUT_MAPPING_EVENT_LISTENER: TNullInputMappingEventListener;
begin
  abInitStatics();
  Result := abValue_NULL_INPUT_MAPPING_EVENT_LISTENER;
end;


function TNullInputMappingEventListener.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullInputMappingEventListener.Create;
begin
  inherited Create;
end;
    

// throws Exception
procedure TNullInputMappingEventListener.onInputMappingEvent(inputMappingEvent_: TInputMappingEvent);
begin
end;
    

procedure TNullInputMappingEventListener.onEvent(eventObject: TAllBinaryEventObject);
begin
end;

function abConstructTNullInputMappingEventListener: TObject;
begin
  Result := TNullInputMappingEventListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullInputMappingEventListener, 'org.allbinary.game.input.mapping.event.NullInputMappingEventListener', @abConstructTNullInputMappingEventListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullInputMappingEventListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.mapping.event.NullInputMappingEventListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

