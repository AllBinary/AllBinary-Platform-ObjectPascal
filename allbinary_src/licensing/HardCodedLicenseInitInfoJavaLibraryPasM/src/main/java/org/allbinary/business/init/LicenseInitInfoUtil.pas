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
// package org.allbinary.business.init
unit LicenseInitInfoUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LicenseInitInfo;

type
  {AB:TYPES}
  TLicenseInitInfoUtil = class(TObject)
  public
    INITFILENAME: string;
    ABOUT: string;
    PRIVACY_POLICY: string;
    OFFICIAL_ALLBINARY_SERVICES_SERVER: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLicenseInitInfoUtil;
    class function abRead_instance: TLicenseInitInfoUtil; static;
    class property instance: TLicenseInitInfoUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TLicenseInitInfoUtil; static;
        procedure setFilePath(filePath: string); virtual;
        constructor Create;
        procedure write(initData: TLicenseInitInfo); virtual;
        function read: TLicenseInitInfo; virtual;
        function readAgain(initializeCounter: Integer): TLicenseInitInfo; virtual;
  end;

implementation

{AB:CODE}

procedure TLicenseInitInfoUtil.InitFields;
begin
  Self.INITFILENAME := 'licenseinitdata.dat';
  Self.ABOUT := 'about';
  Self.PRIVACY_POLICY := 'privacy_policy';
  Self.OFFICIAL_ALLBINARY_SERVICES_SERVER := 'https://services.allbinary.com/LicServ/serverssl.php';
end;
class procedure TLicenseInitInfoUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLicenseInitInfoUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLicenseInitInfoUtil.abRead_instance: TLicenseInitInfoUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TLicenseInitInfoUtil.getInstance: TLicenseInitInfoUtil;
begin
        Exit(TLicenseInitInfoUtil.instance);
end;
    

procedure TLicenseInitInfoUtil.setFilePath(filePath: string);
begin
    TJava.MonitorEnter(Self);
    try
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

constructor TLicenseInitInfoUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

// throws Exception
procedure TLicenseInitInfoUtil.write(initData: TLicenseInitInfo);
begin
    TJava.MonitorEnter(Self);
    try
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

// throws Exception
function TLicenseInitInfoUtil.read: TLicenseInitInfo;
begin
    TJava.MonitorEnter(Self);
    try
        Exit(Self.readAgain(0));
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

// throws Exception
function TLicenseInitInfoUtil.readAgain(initializeCounter: Integer): TLicenseInitInfo;
var
  licenseInitInfo_: TLicenseInitInfo;
begin
    TJava.MonitorEnter(Self);
    try
        licenseInitInfo_ := TLicenseInitInfo.Create();
        licenseInitInfo_.clearServers();
        licenseInitInfo_.addServer(Self.OFFICIAL_ALLBINARY_SERVICES_SERVER);
        Exit(licenseInitInfo_);
    finally
    TJava.MonitorExit(Self);
    end;
end;

function abConstructTLicenseInitInfoUtil: TObject;
begin
  Result := TLicenseInitInfoUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLicenseInitInfoUtil, 'org.allbinary.business.init.LicenseInitInfoUtil', @abConstructTLicenseInitInfoUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLicenseInitInfoUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.business.init.LicenseInitInfoUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

