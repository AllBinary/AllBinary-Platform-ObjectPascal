// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
unit CacheTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CacheType;

type
  {AB:TYPES}
  TCacheTypeFactory = class(TObject)
  public
    NO_CACHE: TCacheType;
    CACHE: TCacheType;
    SET_: TCacheType;
    CACHE_VECTOR: TCacheType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCacheTypeFactory;
    class function abRead_instance: TCacheTypeFactory; static;
    class property instance: TCacheTypeFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCacheTypeFactory; static;
  end;

implementation
uses
  StringUtil;


{AB:CODE}

procedure TCacheTypeFactory.InitFields;
begin
  Self.NO_CACHE := TCacheType.Create(TStringUtil.getInstance().EMPTY_STRING, TStringUtil.getInstance().EMPTY_STRING);
  Self.CACHE := TCacheType.Create(TStringUtil.getInstance().EMPTY_STRING, TStringUtil.getInstance().EMPTY_STRING);
  Self.SET_ := TCacheType.Create(TStringUtil.getInstance().EMPTY_STRING, 'Set');
  Self.CACHE_VECTOR := TCacheType.Create(TStringUtil.getInstance().EMPTY_STRING, TStringUtil.getInstance().EMPTY_STRING);
end;
class procedure TCacheTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCacheTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCacheTypeFactory.abRead_instance: TCacheTypeFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCacheTypeFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCacheTypeFactory.getInstance: TCacheTypeFactory;
begin
        Exit(TCacheTypeFactory.instance);
end;

function abConstructTCacheTypeFactory: TObject;
begin
  Result := TCacheTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCacheTypeFactory, 'org.allbinary.logic.util.cache.CacheTypeFactory', @abConstructTCacheTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCacheTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.util.cache.CacheTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

