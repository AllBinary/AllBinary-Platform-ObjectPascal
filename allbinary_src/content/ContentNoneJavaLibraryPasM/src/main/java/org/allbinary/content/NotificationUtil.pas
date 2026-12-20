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
// package org.allbinary.content
unit NotificationUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Command;

type
  {AB:TYPES}
  TNotificationUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNotificationUtil;
    class function abRead_SINGLETON: TNotificationUtil; static;
    class property SINGLETON: TNotificationUtil read abRead_SINGLETON;
    constructor Create;
        class function getInstance: TNotificationUtil; static;
        procedure notify(command_: TCommand; resource: string; message: string); virtual;
  end;

implementation

{AB:CODE}
class procedure TNotificationUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNotificationUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNotificationUtil.abRead_SINGLETON: TNotificationUtil;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TNotificationUtil.Create;
begin
  inherited Create;
end;
    

class function TNotificationUtil.getInstance: TNotificationUtil;
begin
        Exit(TNotificationUtil.SINGLETON);
end;
    

procedure TNotificationUtil.notify(command_: TCommand; resource: string; message: string);
begin
end;

function abConstructTNotificationUtil: TObject;
begin
  Result := TNotificationUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNotificationUtil, 'org.allbinary.content.NotificationUtil', @abConstructTNotificationUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNotificationUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.content.NotificationUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

