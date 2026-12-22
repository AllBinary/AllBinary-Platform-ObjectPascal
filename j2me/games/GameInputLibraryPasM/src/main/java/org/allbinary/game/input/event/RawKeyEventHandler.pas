{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input.event
unit RawKeyEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, BasicArrayList, RawKeyEventListener;

type
  {AB:TYPES}
  TRawKeyEventHandler = class(TObject)
  public
    logUtil: TLogUtil;
    eventListenerInterfaceList: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRawKeyEventHandler;
    class function abRead_instance: TRawKeyEventHandler; static;
    class property instance: TRawKeyEventHandler read abRead_instance;
    class var TOTAL_LISTENERS: string;
    class var LISTENER_LABEL: string;
    procedure InitFields;
        class function getInstance: TRawKeyEventHandler; static;
        constructor Create;
        procedure removeAllListeners; virtual;
        procedure addListeners(vector: TBasicArrayList); virtual;
        procedure addListenerSingleThreaded(eventListenerInterface: IRawKeyEventListener); virtual;
        procedure addListener(eventListenerInterface: IRawKeyEventListener); virtual;
        procedure removeListenerSingleThreaded(eventListenerInterface: IRawKeyEventListener); virtual;
        procedure removeListener(eventListenerInterface: IRawKeyEventListener); virtual;
        procedure fireEvent(keyCode: Integer; deviceId: Integer; repeated: Boolean); virtual;
        procedure process(keyCode: Integer; deviceId: Integer; repeated: Boolean; eventListenerInterface: IRawKeyEventListener); virtual;
        function getEventListenerInterfaceListP: TBasicArrayList; virtual;
        function toString: string; override;
  end;

implementation
uses
  StringMaker, EventStrings, CommonStrings, BasicArrayListD;


{AB:CODE}

procedure TRawKeyEventHandler.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  
end;
class procedure TRawKeyEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRawKeyEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRawKeyEventHandler.abRead_instance: TRawKeyEventHandler;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TRawKeyEventHandler.getInstance: TRawKeyEventHandler;
begin
        Exit(TRawKeyEventHandler.instance);
end;
    

constructor TRawKeyEventHandler.Create;
begin
    inherited Create;
    InitFields;
        Self.eventListenerInterfaceList := TBasicArrayListD.Create();
end;
    

procedure TRawKeyEventHandler.removeAllListeners;
begin
        Self.eventListenerInterfaceList := TBasicArrayListD.Create();
end;
    

procedure TRawKeyEventHandler.addListeners(vector: TBasicArrayList);
var
  eventListenerInterface: IRawKeyEventListener;
  size: Integer;
  index: Integer;
begin
        
        size := vector.size();
        for index := 0 to size - 1 do begin
            eventListenerInterface := (TJava.ToObject(vector.get(index)) as IRawKeyEventListener);
            Self.addListener(eventListenerInterface);
        end;
end;
    

procedure TRawKeyEventHandler.addListenerSingleThreaded(eventListenerInterface: IRawKeyEventListener);
begin
        if not (Self.eventListenerInterfaceList.contains(TJava.ToObject(eventListenerInterface))) then begin
            Self.eventListenerInterfaceList.add(TJava.ToObject(eventListenerInterface));
        end;
end;
    

procedure TRawKeyEventHandler.addListener(eventListenerInterface: IRawKeyEventListener);
begin
        if not (Self.eventListenerInterfaceList.contains(TJava.ToObject(eventListenerInterface))) then begin
            Self.eventListenerInterfaceList.add(TJava.ToObject(eventListenerInterface));
        end;
end;
    

procedure TRawKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface: IRawKeyEventListener);
begin
        Self.eventListenerInterfaceList.remove(TJava.ToObject(eventListenerInterface));
end;
    

procedure TRawKeyEventHandler.removeListener(eventListenerInterface: IRawKeyEventListener);
begin
        Self.eventListenerInterfaceList.remove(TJava.ToObject(eventListenerInterface));
end;
    

// throws Exception
procedure TRawKeyEventHandler.fireEvent(keyCode: Integer; deviceId: Integer; repeated: Boolean);
var
  eventListenerInterface: IRawKeyEventListener;
  index: Integer;
  commonStrings_: TCommonStrings;
begin
        
        index := 0;
        while (index) < (Self.eventListenerInterfaceList.size()) do begin
            try
                eventListenerInterface := (TJava.ToObject(Self.eventListenerInterfaceList.get(index)) as IRawKeyEventListener);
                Self.process(keyCode, deviceId, repeated, eventListenerInterface);
            except
                on e: SysUtils.Exception do begin
                commonStrings_ := TCommonStrings.getInstance();
                Self.logUtil.put(commonStrings_.EXCEPTION, TJava.Box(Self), TEventStrings.getInstance().FIRE_EVENT, TJava.Box(e));
                end;
            end;
            Inc(index);
        end;
end;
    

// throws Exception
procedure TRawKeyEventHandler.process(keyCode: Integer; deviceId: Integer; repeated: Boolean; eventListenerInterface: IRawKeyEventListener);
begin
        eventListenerInterface.onEventRaw(keyCode, deviceId, repeated);
end;
    

function TRawKeyEventHandler.getEventListenerInterfaceListP: TBasicArrayList;
begin
        Exit(Self.eventListenerInterfaceList);
end;
    

function TRawKeyEventHandler.toString: string;
var
  stringBuffer: TStringMaker;
  eventListenerInterface: IRawKeyEventListener;
  index: Integer;
  commonStrings_: TCommonStrings;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(TRawKeyEventHandler.TOTAL_LISTENERS);
        stringBuffer.appendint(Self.eventListenerInterfaceList.size());
        
        index := 0;
        while (index) < (Self.eventListenerInterfaceList.size()) do begin
            try
                eventListenerInterface := (TJava.ToObject(Self.eventListenerInterfaceList.get(index)) as IRawKeyEventListener);
                stringBuffer.append(TRawKeyEventHandler.LISTENER_LABEL);
                stringBuffer.append(TJava.ToString(TJava.ToObject(eventListenerInterface)));
            except
                on e: SysUtils.Exception do begin
                commonStrings_ := TCommonStrings.getInstance();
                Self.logUtil.put(commonStrings_.EXCEPTION, TJava.Box(Self), commonStrings_.TOSTRING, TJava.Box(e));
                end;
            end;
            Inc(index);
        end;
        Exit(stringBuffer.toString());
    finally
        stringBuffer.Free;
    end;
end;

function abConstructTRawKeyEventHandler: TObject;
begin
  Result := TRawKeyEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRawKeyEventHandler, 'org.allbinary.game.input.event.RawKeyEventHandler', @abConstructTRawKeyEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRawKeyEventHandler.abInitStatics();{$endif}
  TRawKeyEventHandler.TOTAL_LISTENERS := 'Total Listeners: ';
  TRawKeyEventHandler.LISTENER_LABEL := ' Listener: ';
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.event.RawKeyEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

