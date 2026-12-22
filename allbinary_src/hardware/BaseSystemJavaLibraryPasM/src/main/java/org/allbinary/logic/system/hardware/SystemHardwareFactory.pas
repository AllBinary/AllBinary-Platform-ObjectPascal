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
// package org.allbinary.logic.system.hardware
unit SystemHardwareFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, GenericOperatingSystem, CommonStrings, HardwareInterface;

type
  {AB:TYPES}
  TSystemHardwareFactory = class(TObject)
  public
    logUtil: TLogUtil;
    commonStrings: TCommonStrings;
    hardwareInterface: IHardwareInterface;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSystemHardwareFactory;
    class function abRead_instance: TSystemHardwareFactory; static;
    class property instance: TSystemHardwareFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TSystemHardwareFactory; overload; static;
        constructor Create;
        function getInstance(operatingSystemInterface: TGenericOperatingSystem): IHardwareInterface; overload; virtual;
        class function static_toString: string; static;
  end;

implementation
uses
  NoHardware, StringMaker, StringUtil;


{AB:CODE}

procedure TSystemHardwareFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonStrings := TCommonStrings.getInstance();
  Self.hardwareInterface := TNoHardware.getInstance();
end;
class procedure TSystemHardwareFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSystemHardwareFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSystemHardwareFactory.abRead_instance: TSystemHardwareFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TSystemHardwareFactory.getInstance: TSystemHardwareFactory;
begin
        Exit(TSystemHardwareFactory.instance);
end;
    

constructor TSystemHardwareFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TSystemHardwareFactory.getInstance(operatingSystemInterface: TGenericOperatingSystem): IHardwareInterface;
begin
        try
            if TJava.ToObject(Self.hardwareInterface) = TJava.ToObject(TNoHardware.getInstance()) then begin
                Self.hardwareInterface := TNoHardware.getInstance();
            end;
            Self.logUtil.putF('Found Hardware', TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_);
        except
            on e: SysUtils.Exception do begin
            Self.logUtil.put(Self.commonStrings.EXCEPTION, TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_, TJava.Box(e));
            end;
        end;
        Exit(Self.hardwareInterface);
end;
    

class function TSystemHardwareFactory.static_toString: string;
var
  systemHardwareFactory_: TSystemHardwareFactory;
  osBuffer: TStringMaker;
begin
        osBuffer := nil;
    try
        systemHardwareFactory_ := TSystemHardwareFactory.getInstance();
        osBuffer.Free; osBuffer := nil; osBuffer := TStringMaker.Create();
        osBuffer.append('Hardware Info: '#10'');
        if (systemHardwareFactory_.hardwareInterface) <> (nil) then begin
            osBuffer.append(systemHardwareFactory_.hardwareInterface.toString());
        end else begin
            osBuffer.append(TStringUtil.getInstance().NULL_STRING);
        end;
        Exit(osBuffer.toString());
    finally
        osBuffer.Free;
    end;
end;

function abConstructTSystemHardwareFactory: TObject;
begin
  Result := TSystemHardwareFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSystemHardwareFactory, 'org.allbinary.logic.system.hardware.SystemHardwareFactory', @abConstructTSystemHardwareFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSystemHardwareFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.hardware.SystemHardwareFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

