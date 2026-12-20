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
// package org.allbinary.logic.system.os.windows
unit WindowsOperatingSystemFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, GenericOperatingSystem;

type
  {AB:TYPES}
  TWindowsOperatingSystemFactory = class(TObject)
  public
    logUtil: TLogUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TWindowsOperatingSystemFactory;
    class function abRead_instance: TWindowsOperatingSystemFactory; static;
    class property instance: TWindowsOperatingSystemFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TWindowsOperatingSystemFactory; static;
        constructor Create;
        function getOperatingSystemInstance: TGenericOperatingSystem; virtual;
  end;

implementation
uses
  WindowsOS, LogConfigTypeFactory, LogConfigTypes, NoOperatingSystem, OperatingSystems, SystemProperties, CommonStrings;


{AB:CODE}

procedure TWindowsOperatingSystemFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;
class procedure TWindowsOperatingSystemFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TWindowsOperatingSystemFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TWindowsOperatingSystemFactory.abRead_instance: TWindowsOperatingSystemFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TWindowsOperatingSystemFactory.getInstance: TWindowsOperatingSystemFactory;
begin
        Exit(TWindowsOperatingSystemFactory.instance);
end;
    

constructor TWindowsOperatingSystemFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TWindowsOperatingSystemFactory.getOperatingSystemInstance: TGenericOperatingSystem;
var
  operatingSystems_: TOperatingSystems;
  osName: string;
  operatingSystemInterface: TGenericOperatingSystem;
  commonStrings_: TCommonStrings;
begin
        try
            operatingSystems_ := TOperatingSystems.getInstance();
            osName := TSystemProperties.getInstance().getName();
            
            if (CompareStr(osName, operatingSystems_.WINDOWS_NT)) = (0) then begin
                operatingSystemInterface := TWindowsOS.Create();
            end else if (CompareStr(osName, operatingSystems_.WINDOWS_10)) = (0) then begin
                operatingSystemInterface := TWindowsOS.Create();
            end else if (CompareStr(osName, operatingSystems_.WINDOWS_11)) = (0) then begin
                operatingSystemInterface := TWindowsOS.Create();
            end else if (CompareStr(osName, operatingSystems_.WINDOWS2000)) = (0) then begin
                operatingSystemInterface := TWindowsOS.Create();
            end else if (CompareStr(osName, operatingSystems_.WINDOWS_XP)) = (0) then begin
                operatingSystemInterface := TWindowsOS.Create();
            end else if (CompareStr(osName, operatingSystems_.WINDOWS_VISTA)) = (0) then begin
                operatingSystemInterface := TWindowsOS.Create();
            end else begin
                if operatingSystems_.isUnknownSpecificOSAllowed() then begin
                    operatingSystemInterface := TWindowsOS.Create();
                end else begin
                    raise SysUtils.Exception.Create('Specific Windows OS Not Supported: ' + osName);
                end;
            end;
            Exit(operatingSystemInterface);
        except
            on e: SysUtils.Exception do begin
            if TLogConfigTypes.LOGGING.contains(TLogConfigTypeFactory.getInstance().FACTORYERROR) then begin
                commonStrings_ := TCommonStrings.getInstance();
                Self.logUtil.put(commonStrings_.EXCEPTION, TJava.Box(Self), commonStrings_.GET_INSTANCE, TJava.Box(e));
            end;
            Exit(TNoOperatingSystem.NO_OPERATING_SYSTEM);
            end;
        end;
end;

function abConstructTWindowsOperatingSystemFactory: TObject;
begin
  Result := TWindowsOperatingSystemFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TWindowsOperatingSystemFactory, 'org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory', @abConstructTWindowsOperatingSystemFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TWindowsOperatingSystemFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

