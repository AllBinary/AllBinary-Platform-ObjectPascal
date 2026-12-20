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
// package org.allbinary.logic.io.path
unit AbPathData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAbPathData = class(TObject)
  public
    EXTENSION_SEP: string;
    SEPARATORCHAR: WideChar;
    SEPARATOR: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAbPathData;
    class function abRead_instance: TAbPathData; static;
    class property instance: TAbPathData read abRead_instance;
    procedure InitFields;
        class function getInstance: TAbPathData; static;
        constructor Create;
  end;

implementation
uses
  FilePathData, StringUtil, CommonSeps;


{AB:CODE}

procedure TAbPathData.InitFields;
begin
  Self.EXTENSION_SEP := TCommonSeps.getInstance().PERIOD;
  Self.SEPARATORCHAR := '/';
  Self.SEPARATOR := TCommonSeps.getInstance().FORWARD_SLASH;
end;
class procedure TAbPathData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAbPathData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAbPathData.abRead_instance: TAbPathData;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TAbPathData.getInstance: TAbPathData;
begin
        Exit(TAbPathData.instance);
end;
    

constructor TAbPathData.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTAbPathData: TObject;
begin
  Result := TAbPathData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAbPathData, 'org.allbinary.logic.io.path.AbPathData', @abConstructTAbPathData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAbPathData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.path.AbPathData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

