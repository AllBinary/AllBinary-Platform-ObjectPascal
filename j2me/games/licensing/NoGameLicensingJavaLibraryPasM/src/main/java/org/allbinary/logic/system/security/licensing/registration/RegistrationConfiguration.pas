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
// package org.allbinary.logic.system.security.licensing.registration
unit RegistrationConfiguration;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TRegistrationConfiguration = class(TObject)
  public
    registrationCode: string;
    NAME: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TRegistrationConfiguration;
    class function abRead_SINGLETON: TRegistrationConfiguration; static;
    class property SINGLETON: TRegistrationConfiguration read abRead_SINGLETON;
    procedure InitFields;
        constructor Create;
        class function getInstance: TRegistrationConfiguration; static;
        procedure read;
        procedure write; virtual;
        function toString: string; override;
        procedure setRegistrationCode(registrationCode: string); virtual;
        function getRegistrationCode: string; virtual;
  end;

implementation
uses
  StringMaker;


{AB:CODE}

procedure TRegistrationConfiguration.InitFields;
begin
  Self.registrationCode := 'No Registration Code';
  Self.NAME := 'registrationid';
end;
class procedure TRegistrationConfiguration.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TRegistrationConfiguration.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRegistrationConfiguration.abRead_SINGLETON: TRegistrationConfiguration;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TRegistrationConfiguration.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TRegistrationConfiguration.getInstance: TRegistrationConfiguration;
begin
        Exit(TRegistrationConfiguration.SINGLETON);
end;
    

// throws Exception
procedure TRegistrationConfiguration.read;
begin
end;
    

// throws Exception
procedure TRegistrationConfiguration.write;
begin
end;
    

function TRegistrationConfiguration.toString: string;
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Exit(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('Registration Code: ').append(Self.getRegistrationCode()).toString());
    finally
        abT1.Free;
    end;
end;
    

procedure TRegistrationConfiguration.setRegistrationCode(registrationCode: string);
begin
        Self.registrationCode := registrationCode;
end;
    

function TRegistrationConfiguration.getRegistrationCode: string;
begin
        Exit(Self.registrationCode);
end;

function abConstructTRegistrationConfiguration: TObject;
begin
  Result := TRegistrationConfiguration.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRegistrationConfiguration, 'org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration', @abConstructTRegistrationConfiguration);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRegistrationConfiguration.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

