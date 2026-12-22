{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.persistance
unit PlatformRecordIdUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AbeClientInformationInterface;

type
  {AB:TYPES}
  TPlatformRecordIdUtil = class(TObject)
  public
    PLATFORM_SHORT_NAME: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPlatformRecordIdUtil;
    class function abRead_instance: TPlatformRecordIdUtil; static;
    class property instance: TPlatformRecordIdUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPlatformRecordIdUtil; static;
        function getRecordId(abeClientInformation: IAbeClientInformationInterface; baseRecordId: string): string; virtual;
  end;

implementation
uses
  CommonSeps, StringMaker;


{AB:CODE}

procedure TPlatformRecordIdUtil.InitFields;
begin
  Self.PLATFORM_SHORT_NAME := 'AVN';
end;
class procedure TPlatformRecordIdUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPlatformRecordIdUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlatformRecordIdUtil.abRead_instance: TPlatformRecordIdUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPlatformRecordIdUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPlatformRecordIdUtil.getInstance: TPlatformRecordIdUtil;
begin
        Exit(TPlatformRecordIdUtil.instance);
end;
    

function TPlatformRecordIdUtil.getRecordId(abeClientInformation: IAbeClientInformationInterface; baseRecordId: string): string;
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Exit(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(abeClientInformation.toShortString()).append(TCommonSeps.getInstance().UNDERSCORE).append(Self.PLATFORM_SHORT_NAME).append(baseRecordId).toString());
    finally
        abT1.Free;
    end;
end;

function abConstructTPlatformRecordIdUtil: TObject;
begin
  Result := TPlatformRecordIdUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlatformRecordIdUtil, 'org.allbinary.persistance.PlatformRecordIdUtil', @abConstructTPlatformRecordIdUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlatformRecordIdUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.persistance.PlatformRecordIdUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

