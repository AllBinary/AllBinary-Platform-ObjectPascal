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
// package org.allbinary.logic.system.security.licensing
unit LicenseStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TLicenseStrings = class(TObject)
  public
    LOCKED: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLicenseStrings;
    class function abRead_instance: TLicenseStrings; static;
    class property instance: TLicenseStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TLicenseStrings; static;
  end;

implementation

{AB:CODE}

procedure TLicenseStrings.InitFields;
begin
  Self.LOCKED := 'Demo Locked Feature';
end;
class procedure TLicenseStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLicenseStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLicenseStrings.abRead_instance: TLicenseStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLicenseStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TLicenseStrings.getInstance: TLicenseStrings;
begin
        Exit(TLicenseStrings.instance);
end;

function abConstructTLicenseStrings: TObject;
begin
  Result := TLicenseStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLicenseStrings, 'org.allbinary.logic.system.security.licensing.LicenseStrings', @abConstructTLicenseStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLicenseStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.security.licensing.LicenseStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

