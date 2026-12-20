// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
unit PoolTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PoolType;

type
  {AB:TYPES}
  TPoolTypeFactory = class(TObject)
  public
    VECTOR_POOL: TPoolType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPoolTypeFactory;
    class function abRead_instance: TPoolTypeFactory; static;
    class property instance: TPoolTypeFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPoolTypeFactory; static;
  end;

implementation
uses
  CacheTypeFactory;


{AB:CODE}

procedure TPoolTypeFactory.InitFields;
begin
  Self.VECTOR_POOL := TPoolType.Create(TCacheTypeFactory.getInstance().NO_CACHE);
end;
class procedure TPoolTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPoolTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPoolTypeFactory.abRead_instance: TPoolTypeFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPoolTypeFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPoolTypeFactory.getInstance: TPoolTypeFactory;
begin
        Exit(TPoolTypeFactory.instance);
end;

function abConstructTPoolTypeFactory: TObject;
begin
  Result := TPoolTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPoolTypeFactory, 'org.allbinary.logic.util.cache.PoolTypeFactory', @abConstructTPoolTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPoolTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.util.cache.PoolTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

