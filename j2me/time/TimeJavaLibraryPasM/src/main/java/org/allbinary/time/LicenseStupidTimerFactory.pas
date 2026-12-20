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
// package org.allbinary.time
unit LicenseStupidTimerFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, StupidTimer;

type
  {AB:TYPES}
  TLicenseStupidTimerFactory = class(TObject)
  public
    class var instance: TStupidTimer;
    constructor Create;
        class function getInstance: TStupidTimer; static;
  end;

implementation

{AB:CODE}

constructor TLicenseStupidTimerFactory.Create;
begin
  inherited Create;
end;
    

class function TLicenseStupidTimerFactory.getInstance: TStupidTimer;
begin
        Exit(TLicenseStupidTimerFactory.instance);
end;

function abConstructTLicenseStupidTimerFactory: TObject;
begin
  Result := TLicenseStupidTimerFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLicenseStupidTimerFactory, 'org.allbinary.time.LicenseStupidTimerFactory', @abConstructTLicenseStupidTimerFactory);
  try
  TLicenseStupidTimerFactory.instance := TStupidTimer.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.time.LicenseStupidTimerFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

