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
unit TimeStampUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  // ActualPlatform
  TTimeStampUtil = class(TObject)
  public
    simpleDataFormat: TSimpleDateFormat;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTimeStampUtil;
    class function abRead_instance: TTimeStampUtil; static;
    class property instance: TTimeStampUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TTimeStampUtil; static;
        constructor Create;
        function getAsString: string; virtual;
  end;

implementation

{AB:CODE}

procedure TTimeStampUtil.InitFields;
begin
  Self.simpleDataFormat := TSimpleDateFormat.Create('yyyy-MM-dd HH:mm:ss.SSS');
end;
class procedure TTimeStampUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTimeStampUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTimeStampUtil.abRead_instance: TTimeStampUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TTimeStampUtil.getInstance: TTimeStampUtil;
begin
        Exit(TTimeStampUtil.instance);
end;
    

constructor TTimeStampUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TTimeStampUtil.getAsString: string;
var
  calendar: TCalendar;
  date: TDateTime;
begin
        calendar := TCalendar.getInstance();
        date := calendar.getTime();
        Exit(Self.simpleDataFormat.format(date));
end;

function abConstructTTimeStampUtil: TObject;
begin
  Result := TTimeStampUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTimeStampUtil, 'org.allbinary.time.TimeStampUtil', @abConstructTTimeStampUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTimeStampUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.time.TimeStampUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

