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
// package org.allbinary.logic.communication.log.config.type
unit LogConfigTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogConfigType;

type
  {AB:TYPES}
  TLogConfigTypeFactory = class(TObject)
  public
    NO_DESCRIPTION: string;
    OS: TLogConfigType;
    FACTORYERROR: TLogConfigType;
    FILE_: TLogConfigType;
    FILEERROR: TLogConfigType;
    IDLOGGING: TLogConfigType;
    REPLACE: TLogConfigType;
    REPLACE_INFO: TLogConfigType;
    REPLACEERROR: TLogConfigType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLogConfigTypeFactory;
    class function abRead_instance: TLogConfigTypeFactory; static;
    class property instance: TLogConfigTypeFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TLogConfigTypeFactory; static;
        constructor Create;
  end;

implementation
uses
  LogConfigTypes;


{AB:CODE}

procedure TLogConfigTypeFactory.InitFields;
begin
  Self.NO_DESCRIPTION := 'No Description';
  Self.OS := TLogConfigType.Create('Operating System', Self.NO_DESCRIPTION);
  Self.FACTORYERROR := TLogConfigType.Create('Factory Error', Self.NO_DESCRIPTION);
  Self.FILE_ := TLogConfigType.Create('File', Self.NO_DESCRIPTION);
  Self.FILEERROR := TLogConfigType.Create('File Error', Self.NO_DESCRIPTION);
  Self.IDLOGGING := TLogConfigType.Create('ID Logging', Self.NO_DESCRIPTION);
  Self.REPLACE := TLogConfigType.Create('Replace', Self.NO_DESCRIPTION);
  Self.REPLACE_INFO := TLogConfigType.Create('Replace Info', Self.NO_DESCRIPTION);
  Self.REPLACEERROR := TLogConfigType.Create('Replace Error', Self.NO_DESCRIPTION);
end;
class procedure TLogConfigTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLogConfigTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLogConfigTypeFactory.abRead_instance: TLogConfigTypeFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TLogConfigTypeFactory.getInstance: TLogConfigTypeFactory;
begin
        Exit(TLogConfigTypeFactory.instance);
end;
    

constructor TLogConfigTypeFactory.Create;
begin
    inherited Create;
    InitFields;
        TLogConfigTypes.LOGGING.add(Self.OS);
        TLogConfigTypes.LOGGING.add(Self.FACTORYERROR);
end;

function abConstructTLogConfigTypeFactory: TObject;
begin
  Result := TLogConfigTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLogConfigTypeFactory, 'org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory', @abConstructTLogConfigTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLogConfigTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

