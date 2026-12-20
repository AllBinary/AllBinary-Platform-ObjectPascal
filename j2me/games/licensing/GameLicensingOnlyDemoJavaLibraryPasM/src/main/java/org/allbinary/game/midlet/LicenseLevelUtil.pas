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
// package org.allbinary.game.midlet
unit LicenseLevelUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TLicenseLevelUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLicenseLevelUtil;
    class function abRead_instance: TLicenseLevelUtil; static;
    class property instance: TLicenseLevelUtil read abRead_instance;
    constructor Create;
        class function getInstance: TLicenseLevelUtil; static;
        function getMaxLevel(maxLevel: Integer; demoLevel: Integer): Integer; virtual;
  end;

implementation

{AB:CODE}
class procedure TLicenseLevelUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLicenseLevelUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLicenseLevelUtil.abRead_instance: TLicenseLevelUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLicenseLevelUtil.Create;
begin
  inherited Create;
end;
    

class function TLicenseLevelUtil.getInstance: TLicenseLevelUtil;
begin
        Exit(TLicenseLevelUtil.instance);
end;
    

function TLicenseLevelUtil.getMaxLevel(maxLevel: Integer; demoLevel: Integer): Integer;
begin
        Exit(demoLevel);
end;

function abConstructTLicenseLevelUtil: TObject;
begin
  Result := TLicenseLevelUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLicenseLevelUtil, 'org.allbinary.game.midlet.LicenseLevelUtil', @abConstructTLicenseLevelUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLicenseLevelUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.midlet.LicenseLevelUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

