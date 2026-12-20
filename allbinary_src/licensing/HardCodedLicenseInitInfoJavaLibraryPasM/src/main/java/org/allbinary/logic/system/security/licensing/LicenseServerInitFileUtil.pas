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
unit LicenseServerInitFileUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TLicenseServerInitFileUtil = class(TObject)
  public
    constructor Create;
        procedure init;
        procedure write;
  end;

implementation

{AB:CODE}

constructor TLicenseServerInitFileUtil.Create;
begin
  inherited Create;
end;
    

procedure TLicenseServerInitFileUtil.init;
begin
end;
    

procedure TLicenseServerInitFileUtil.write;
begin
end;

function abConstructTLicenseServerInitFileUtil: TObject;
begin
  Result := TLicenseServerInitFileUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLicenseServerInitFileUtil, 'org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil', @abConstructTLicenseServerInitFileUtil);
  TJava.ClinitRan;
  {AB:END}

end.

