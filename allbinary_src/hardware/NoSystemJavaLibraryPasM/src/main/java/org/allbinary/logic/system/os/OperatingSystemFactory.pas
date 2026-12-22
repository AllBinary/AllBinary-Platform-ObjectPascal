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
// package org.allbinary.logic.system.os
unit OperatingSystemFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, GenericOperatingSystem;

type
  {AB:TYPES}
  TOperatingSystemFactory = class(TObject)
  public
    logUtil: TLogUtil;
    genericOperatingSystem: TGenericOperatingSystem;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOperatingSystemFactory;
    class function abRead_instance: TOperatingSystemFactory; static;
    class property instance: TOperatingSystemFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TOperatingSystemFactory; static;
        constructor Create;
        function getOperatingSystemInstance: TGenericOperatingSystem; virtual;
  end;

implementation
uses
  NoOperatingSystem, StringMaker, CommonStrings;


{AB:CODE}

procedure TOperatingSystemFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.genericOperatingSystem := TNoOperatingSystem.NO_OPERATING_SYSTEM;
end;
class procedure TOperatingSystemFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOperatingSystemFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOperatingSystemFactory.abRead_instance: TOperatingSystemFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TOperatingSystemFactory.getInstance: TOperatingSystemFactory;
begin
        Exit(TOperatingSystemFactory.instance);
end;
    

constructor TOperatingSystemFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TOperatingSystemFactory.getOperatingSystemInstance: TGenericOperatingSystem;
var
  commonStrings_: TCommonStrings;
  osString: string;
  abT1: TStringMaker;
begin
    TJava.MonitorEnter(Self);
    try
        abT1 := nil;
    try
        commonStrings_ := TCommonStrings.getInstance();
        try
            osString := TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('OperatingSystem Info: ').append(Self.genericOperatingSystem.toString()).toString();
            WriteLn(osString);
            Self.logUtil.putF(osString, TJava.Box(Self), commonStrings_.GET_INSTANCE);
        except
            on e: SysUtils.Exception do begin
            Self.logUtil.put(commonStrings_.EXCEPTION, TJava.Box(Self), commonStrings_.GET_INSTANCE, TJava.Box(e));
            end;
        end;
        Exit(Self.genericOperatingSystem);
    finally
        abT1.Free;
    end;
    finally
    TJava.MonitorExit(Self);
    end;
end;

function abConstructTOperatingSystemFactory: TObject;
begin
  Result := TOperatingSystemFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOperatingSystemFactory, 'org.allbinary.logic.system.os.OperatingSystemFactory', @abConstructTOperatingSystemFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOperatingSystemFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.os.OperatingSystemFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

