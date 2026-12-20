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
// package org.allbinary.logic.io
unit AbIOSystem;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAbIOSystem = class(TObject)
  public
    type_: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAbIOSystem;
    class function abRead_instance: TAbIOSystem; static;
    class property instance: TAbIOSystem read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TAbIOSystem; static;
        function getType: string; virtual;
        function isType(type_: string): Boolean; virtual;
  end;

implementation

{AB:CODE}

procedure TAbIOSystem.InitFields;
begin
  Self.type_ := 'java.io';
end;
class procedure TAbIOSystem.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAbIOSystem.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAbIOSystem.abRead_instance: TAbIOSystem;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAbIOSystem.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TAbIOSystem.getInstance: TAbIOSystem;
begin
        Exit(TAbIOSystem.instance);
end;
    

function TAbIOSystem.getType: string;
begin
        Exit(Self.type_);
end;
    

function TAbIOSystem.isType(type_: string): Boolean;
begin
        if (CompareStr(Self.type_, type_)) = (0) then begin
            Exit(True);
        end else begin
            Exit(False);
        end;
end;

function abConstructTAbIOSystem: TObject;
begin
  Result := TAbIOSystem.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAbIOSystem, 'org.allbinary.logic.io.AbIOSystem', @abConstructTAbIOSystem);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAbIOSystem.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.AbIOSystem', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

