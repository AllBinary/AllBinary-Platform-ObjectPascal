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
unit LockedFeatureNotificationUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameNotificationEvent, BasicColor;

type
  {AB:TYPES}
  TLockedFeatureNotificationUtil = class(TObject)
  public
    gameNotificationEvent: TGameNotificationEvent;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLockedFeatureNotificationUtil;
    class function abRead_instance: TLockedFeatureNotificationUtil; static;
    class property instance: TLockedFeatureNotificationUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TLockedFeatureNotificationUtil; static;
        procedure fire; virtual;
        procedure fireWithColor(basicColor_: TBasicColor); virtual;
  end;

implementation
uses
  LicenseStrings, GameNotificationEventHandler, BasicColorFactory, BooleanFactory, SmallIntegerSingletonFactory, ErrorSound, PrimaryPlayerQueueFactory;


{AB:CODE}

procedure TLockedFeatureNotificationUtil.InitFields;
begin
  Self.gameNotificationEvent := TGameNotificationEvent.Create(TJava.Box(Self), TLicenseStrings.getInstance().LOCKED, TSmallIntegerSingletonFactory.getInstance().getAt(3), TBasicColorFactory.getInstance().RED, TBooleanFactory.getInstance().FALSE_);
end;
class procedure TLockedFeatureNotificationUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLockedFeatureNotificationUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLockedFeatureNotificationUtil.abRead_instance: TLockedFeatureNotificationUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLockedFeatureNotificationUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TLockedFeatureNotificationUtil.getInstance: TLockedFeatureNotificationUtil;
begin
        Exit(TLockedFeatureNotificationUtil.instance);
end;
    

// throws Exception
procedure TLockedFeatureNotificationUtil.fire;
begin
        TPrimaryPlayerQueueFactory.getInstance().add(TErrorSound.getInstance());
        TGameNotificationEventHandler.getInstance().fireEvent(Self.gameNotificationEvent);
end;
    

// throws Exception
procedure TLockedFeatureNotificationUtil.fireWithColor(basicColor_: TBasicColor);
begin
        TPrimaryPlayerQueueFactory.getInstance().add(TErrorSound.getInstance());
        Self.gameNotificationEvent.setBasicColorP(basicColor_);
        TGameNotificationEventHandler.getInstance().fireEvent(Self.gameNotificationEvent);
end;

function abConstructTLockedFeatureNotificationUtil: TObject;
begin
  Result := TLockedFeatureNotificationUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLockedFeatureNotificationUtil, 'org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil', @abConstructTLockedFeatureNotificationUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLockedFeatureNotificationUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

