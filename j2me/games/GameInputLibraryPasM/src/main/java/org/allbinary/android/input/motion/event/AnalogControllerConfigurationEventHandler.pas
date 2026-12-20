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
// package org.allbinary.android.input.motion.event
unit AnalogControllerConfigurationEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject, EventListenerInterface, BasicEventHandler, BasicArrayList, AnalogControllerConfigurationEventListenerInterface;

type
  {AB:TYPES}
  TAnalogControllerConfigurationEventHandler = class(TBasicEventHandler)
  public
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAnalogControllerConfigurationEventHandler;
    class function abRead_instance: TAnalogControllerConfigurationEventHandler; static;
    class property instance: TAnalogControllerConfigurationEventHandler read abRead_instance;
    procedure InitFields;
        class function getInstance: TAnalogControllerConfigurationEventHandler; static;
        constructor Create;
        procedure addListener(analogControllerConfigurationEventListenerInterface_: IAnalogControllerConfigurationEventListenerInterface); virtual;
        procedure removeAllListeners; override;
        procedure removeListener(eventListenerInterface_: IEventListenerInterface); override;
        procedure fireEvent(eventObject: TAllBinaryEventObject); override;
        procedure process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface); override;
  end;

implementation
uses
  AnalogControllerConfigurationEvent, EventStrings, BasicArrayListD;


{AB:CODE}

procedure TAnalogControllerConfigurationEventHandler.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
end;
class procedure TAnalogControllerConfigurationEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAnalogControllerConfigurationEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAnalogControllerConfigurationEventHandler.abRead_instance: TAnalogControllerConfigurationEventHandler;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TAnalogControllerConfigurationEventHandler.getInstance: TAnalogControllerConfigurationEventHandler;
begin
        Exit(TAnalogControllerConfigurationEventHandler.instance);
end;
    

constructor TAnalogControllerConfigurationEventHandler.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TAnalogControllerConfigurationEventHandler.addListener(analogControllerConfigurationEventListenerInterface_: IAnalogControllerConfigurationEventListenerInterface);
begin
        if not (Self.list.contains(TJava.ToObject(analogControllerConfigurationEventListenerInterface_))) then begin
            Self.list.add(TJava.ToObject(analogControllerConfigurationEventListenerInterface_));
        end;
end;
    

procedure TAnalogControllerConfigurationEventHandler.removeAllListeners;
begin
        Self.list.clear();
        inherited removeAllListeners();
end;
    

procedure TAnalogControllerConfigurationEventHandler.removeListener(eventListenerInterface_: IEventListenerInterface);
begin
        Self.list.remove(TJava.ToObject(eventListenerInterface_));
        inherited removeListener(eventListenerInterface_);
end;
    

// throws Exception
procedure TAnalogControllerConfigurationEventHandler.fireEvent(eventObject: TAllBinaryEventObject);
var
  playerGameInput: IAnalogControllerConfigurationEventListenerInterface;
  index: Integer;
begin
        index := Self.list.size();
        while (TJava.PreDec(index)) >= (0) do begin
            try
                playerGameInput := (TJava.ToObject(Self.list.objectArray[index]) as IAnalogControllerConfigurationEventListenerInterface);
                playerGameInput.onAnalogControllerConfigurationEvent(TAnalogControllerConfigurationEvent(TJava.ToObject(eventObject)));
            except
                on e: SysUtils.Exception do begin
                Self.logUtil.put(Self.commonStrings.EXCEPTION, TJava.Box(Self), TEventStrings.getInstance().FIRE_EVENT, TJava.Box(e));
                end;
            end;
        end;
        inherited fireEvent(eventObject);
end;
    

// throws Exception
procedure TAnalogControllerConfigurationEventHandler.process(eventObject: TAllBinaryEventObject; eventListenerInterface_: IEventListenerInterface);
var
  analogControllerConfigurationEventListenerInterface_: IAnalogControllerConfigurationEventListenerInterface;
begin
        analogControllerConfigurationEventListenerInterface_ := ((TJava.ToObject(eventListenerInterface_) as IAnalogControllerConfigurationEventListenerInterface));
        analogControllerConfigurationEventListenerInterface_.onAnalogControllerConfigurationEvent(TAnalogControllerConfigurationEvent(TJava.ToObject(eventObject)));
end;

function abConstructTAnalogControllerConfigurationEventHandler: TObject;
begin
  Result := TAnalogControllerConfigurationEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAnalogControllerConfigurationEventHandler, 'org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler', @abConstructTAnalogControllerConfigurationEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAnalogControllerConfigurationEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

