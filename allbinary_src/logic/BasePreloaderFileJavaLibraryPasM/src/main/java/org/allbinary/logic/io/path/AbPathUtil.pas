{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.logic.io.path
unit AbPathUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AbPath;

type
  {AB:TYPES}
  TAbPathUtil = class(TObject)
  public
    NO_ABPATH: TAbPath;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAbPathUtil;
    class function abRead_instance: TAbPathUtil; static;
    class property instance: TAbPathUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TAbPathUtil; static;
  end;

implementation

{AB:CODE}

procedure TAbPathUtil.InitFields;
begin
  Self.NO_ABPATH := TAbPath.createAbPath();
end;
class procedure TAbPathUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAbPathUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAbPathUtil.abRead_instance: TAbPathUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAbPathUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TAbPathUtil.getInstance: TAbPathUtil;
begin
        Exit(TAbPathUtil.instance);
end;

function abConstructTAbPathUtil: TObject;
begin
  Result := TAbPathUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAbPathUtil, 'org.allbinary.logic.io.path.AbPathUtil', @abConstructTAbPathUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAbPathUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.path.AbPathUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

