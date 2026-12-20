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
// package org.allbinary.logic.java.bool
unit BooleanFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBooleanFactory = class(TObject)
  public
    TRUE_: Boolean;
    FALSE_: Boolean;
    TRUE_STRING: string;
    FALSE_STRING: string;
    YES: string;
    NO: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TBooleanFactory;
    class function abRead_instance: TBooleanFactory; static;
    class property instance: TBooleanFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TBooleanFactory; static;
        function toStringb(bool: Boolean): string; virtual;
  end;

implementation

{AB:CODE}

procedure TBooleanFactory.InitFields;
begin
  Self.TRUE_ := True;
  Self.FALSE_ := False;
  Self.TRUE_STRING := Self.TRUE_.toString();
  Self.FALSE_STRING := Self.FALSE_.toString();
  Self.YES := 'yes';
  Self.NO := 'no';
end;
class procedure TBooleanFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TBooleanFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBooleanFactory.abRead_instance: TBooleanFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TBooleanFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TBooleanFactory.getInstance: TBooleanFactory;
begin
        Exit(TBooleanFactory.instance);
end;
    

function TBooleanFactory.toStringb(bool: Boolean): string;
begin
        if bool then begin
            Exit(Self.TRUE_STRING);
        end else begin
            Exit(Self.FALSE_STRING);
        end;
end;

function abConstructTBooleanFactory: TObject;
begin
  Result := TBooleanFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBooleanFactory, 'org.allbinary.logic.java.bool.BooleanFactory', @abConstructTBooleanFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBooleanFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.java.bool.BooleanFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

