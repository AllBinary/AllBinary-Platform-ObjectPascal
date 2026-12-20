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
// package org.allbinary.logic.util.event
unit NullEventListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface;

type
  {AB:TYPES}
  TNullEventListener = class(TInterfacedObject, IEventListenerInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_EVENT_LISTENER: TNullEventListener;
    class function abRead_NULL_EVENT_LISTENER: TNullEventListener; static;
    class property NULL_EVENT_LISTENER: TNullEventListener read abRead_NULL_EVENT_LISTENER;
    function JavaObject: TObject;
    constructor Create;
        procedure onEvent(eventObject: TAllBinaryEventObject); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullEventListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_EVENT_LISTENER := TNullEventListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullEventListener.abRead_NULL_EVENT_LISTENER: TNullEventListener;
begin
  abInitStatics();
  Result := abValue_NULL_EVENT_LISTENER;
end;


function TNullEventListener.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullEventListener.Create;
begin
  inherited Create;
end;
    

procedure TNullEventListener.onEvent(eventObject: TAllBinaryEventObject);
begin
end;

function abConstructTNullEventListener: TObject;
begin
  Result := TNullEventListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullEventListener, 'org.allbinary.logic.util.event.NullEventListener', @abConstructTNullEventListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullEventListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.util.event.NullEventListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

