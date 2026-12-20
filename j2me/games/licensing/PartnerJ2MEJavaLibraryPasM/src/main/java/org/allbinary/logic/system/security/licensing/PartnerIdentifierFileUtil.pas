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
unit PartnerIdentifierFileUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil;

type
  {AB:TYPES}
  TPartnerIdentifierFileUtil = class(TObject)
  public
    logUtil: TLogUtil;
    FILE_NAME: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPartnerIdentifierFileUtil;
    class function abRead_instance: TPartnerIdentifierFileUtil; static;
    class property instance: TPartnerIdentifierFileUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPartnerIdentifierFileUtil; static;
        function get: string; virtual;
  end;

implementation
uses
  ResourceUtil, StringUtil, CommonStrings;


{AB:CODE}

procedure TPartnerIdentifierFileUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.FILE_NAME := 'partner.txt';
end;
class procedure TPartnerIdentifierFileUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPartnerIdentifierFileUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPartnerIdentifierFileUtil.abRead_instance: TPartnerIdentifierFileUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPartnerIdentifierFileUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPartnerIdentifierFileUtil.getInstance: TPartnerIdentifierFileUtil;
begin
        Exit(TPartnerIdentifierFileUtil.instance);
end;
    

function TPartnerIdentifierFileUtil.get: string;
var
  resourceUtil_: TResourceUtil;
  inputStream: TInputStream;
  inputStreamReader_: TInputStreamReader;
  chars: TArray<WideChar>;
  size: Integer;
  partnerString: string;
  commonStrings_: TCommonStrings;
begin
        try
            resourceUtil_ := TResourceUtil.getInstance();
            inputStream := resourceUtil_.getResourceAsStream(Self.FILE_NAME);
            inputStreamReader_ := TInputStreamReader.Create(inputStream);
            chars := TJava.NewArray<WideChar>(30);
            size := inputStreamReader_.read(chars);
            partnerString := TStringUtil.getInstance().EMPTY_STRING;
            if (size) > (0) then begin
                partnerString := TJava.NewString(chars, 0, size);
            end;
            inputStreamReader_.close();
            Exit(partnerString);
        except
            on e: SysUtils.Exception do begin
            commonStrings_ := TCommonStrings.getInstance();
            Self.logUtil.put(commonStrings_.EXCEPTION, TJava.Box(Self), commonStrings_.GET, TJava.Box(e));
            Exit(TStringUtil.getInstance().NULL_STRING);
            end;
        end;
end;

function abConstructTPartnerIdentifierFileUtil: TObject;
begin
  Result := TPartnerIdentifierFileUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPartnerIdentifierFileUtil, 'org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil', @abConstructTPartnerIdentifierFileUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPartnerIdentifierFileUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

