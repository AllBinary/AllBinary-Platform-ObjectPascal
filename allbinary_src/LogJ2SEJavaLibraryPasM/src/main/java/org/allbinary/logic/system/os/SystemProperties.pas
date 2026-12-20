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
unit SystemProperties;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  // ActualPlatform
  TSystemProperties = class(TObject)
  public
    OS_NAME: string;
    OS_ARCH: string;
    OS_VERSION: string;
    USER_HOME: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSystemProperties;
    class function abRead_instance: TSystemProperties; static;
    class property instance: TSystemProperties read abRead_instance;
    procedure InitFields;
        class function getInstance: TSystemProperties; static;
        constructor Create;
        function getName: string; virtual;
        function getArch: string; virtual;
        function getVersion: string; virtual;
        function getUserHomePath: string; virtual;
  end;

implementation

{AB:CODE}

procedure TSystemProperties.InitFields;
begin
  Self.OS_NAME := 'os.name';
  Self.OS_ARCH := 'os.arch';
  Self.OS_VERSION := 'os.version';
  Self.USER_HOME := 'user.home';
end;
class procedure TSystemProperties.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSystemProperties.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSystemProperties.abRead_instance: TSystemProperties;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TSystemProperties.getInstance: TSystemProperties;
begin
        Exit(TSystemProperties.instance);
end;
    

constructor TSystemProperties.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TSystemProperties.getName: string;
begin
        Exit(TJava.GetProperty(Self.OS_NAME));
end;
    

function TSystemProperties.getArch: string;
begin
        Exit(TJava.GetProperty(Self.OS_ARCH));
end;
    

function TSystemProperties.getVersion: string;
begin
        Exit(TJava.GetProperty(Self.OS_VERSION));
end;
    

function TSystemProperties.getUserHomePath: string;
begin
        Exit(TJava.GetProperty(Self.USER_HOME));
end;

function abConstructTSystemProperties: TObject;
begin
  Result := TSystemProperties.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSystemProperties, 'org.allbinary.logic.system.os.SystemProperties', @abConstructTSystemProperties);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSystemProperties.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.os.SystemProperties', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

