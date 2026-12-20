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
// package org.allbinary.business.error
unit ErrorData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TErrorData = class(TObject)
  public
    NAME: string;
    TEXT: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TErrorData;
    class function abRead_instance: TErrorData; static;
    class property instance: TErrorData read abRead_instance;
    procedure InitFields;
        class function getInstance: TErrorData; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TErrorData.InitFields;
begin
  Self.NAME := 'ERROR_NAME';
  Self.TEXT := 'ERROR_TEXT';
end;
class procedure TErrorData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TErrorData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TErrorData.abRead_instance: TErrorData;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TErrorData.getInstance: TErrorData;
begin
        Exit(TErrorData.instance);
end;
    

constructor TErrorData.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTErrorData: TObject;
begin
  Result := TErrorData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TErrorData, 'org.allbinary.business.error.ErrorData', @abConstructTErrorData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TErrorData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.business.error.ErrorData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

