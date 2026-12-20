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
unit NoTimeDelayHelper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TimeDelayHelper;

type
  {AB:TYPES}
  TNoTimeDelayHelper = class(TTimeDelayHelper)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNoTimeDelayHelper;
    class function abRead_SINGLETON: TNoTimeDelayHelper; static;
    class property SINGLETON: TNoTimeDelayHelper read abRead_SINGLETON;
        constructor Create;
        function isTimeTNT: Boolean; override;
        function isTimeSinceTNT(delay: Integer): Boolean; override;
        function isTime(currentTime: Int64): Boolean; override;
        function isTimeSince(delay: Integer; currentTime: Int64): Boolean; override;
  end;

implementation

{AB:CODE}
class procedure TNoTimeDelayHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNoTimeDelayHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoTimeDelayHelper.abRead_SINGLETON: TNoTimeDelayHelper;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TNoTimeDelayHelper.Create;
begin
        inherited Create(0);
end;
    

function TNoTimeDelayHelper.isTimeTNT: Boolean;
begin
        Exit(True);
end;
    

function TNoTimeDelayHelper.isTimeSinceTNT(delay: Integer): Boolean;
begin
        Exit(True);
end;
    

function TNoTimeDelayHelper.isTime(currentTime: Int64): Boolean;
begin
        Exit(True);
end;
    

function TNoTimeDelayHelper.isTimeSince(delay: Integer; currentTime: Int64): Boolean;
begin
        Exit(True);
end;

function abConstructTNoTimeDelayHelper: TObject;
begin
  Result := TNoTimeDelayHelper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoTimeDelayHelper, 'org.allbinary.time.NoTimeDelayHelper', @abConstructTNoTimeDelayHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoTimeDelayHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.time.NoTimeDelayHelper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

