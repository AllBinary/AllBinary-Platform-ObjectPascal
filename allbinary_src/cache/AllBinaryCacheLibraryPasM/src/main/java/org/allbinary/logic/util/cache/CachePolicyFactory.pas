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
// package org.allbinary.logic.util.cache
unit CachePolicyFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CachePolicy;

type
  {AB:TYPES}
  TCachePolicyFactory = class(TObject)
  public
    NAME: string;
    MAX_TIME_THOUSAND_MAX: TCachePolicy;
    THIRTY_MINUTES_TEN_THOUSAND_MAX: TCachePolicy;
    THIRTY_MINUTES_FIFTY_THOUSAND_MAX: TCachePolicy;
    ONE_MINUTE_FIVE_MAX: TCachePolicy;
    ONE_MINUTE_TEN_MAX: TCachePolicy;
    ONE_MINUTE_ONE_HUNDRED_MAX: TCachePolicy;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCachePolicyFactory;
    class function abRead_instance: TCachePolicyFactory; static;
    class property instance: TCachePolicyFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCachePolicyFactory; static;
  end;

implementation

{AB:CODE}

procedure TCachePolicyFactory.InitFields;
begin
  Self.NAME := 'lru';
  Self.MAX_TIME_THOUSAND_MAX := TCachePolicy.Create(Self.NAME, High(Int64), 1000);
  Self.THIRTY_MINUTES_TEN_THOUSAND_MAX := TCachePolicy.Create(Self.NAME, ((1000) * (60)) * (30), 10000);
  Self.THIRTY_MINUTES_FIFTY_THOUSAND_MAX := TCachePolicy.Create(Self.NAME, ((1000) * (60)) * (30), 100000);
  Self.ONE_MINUTE_FIVE_MAX := TCachePolicy.Create(Self.NAME, ((1000) * (60)) * (1), 5);
  Self.ONE_MINUTE_TEN_MAX := TCachePolicy.Create(Self.NAME, ((1000) * (60)) * (1), 10);
  Self.ONE_MINUTE_ONE_HUNDRED_MAX := TCachePolicy.Create(Self.NAME, ((1000) * (60)) * (1), 100);
end;
class procedure TCachePolicyFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCachePolicyFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCachePolicyFactory.abRead_instance: TCachePolicyFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCachePolicyFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCachePolicyFactory.getInstance: TCachePolicyFactory;
begin
        Exit(TCachePolicyFactory.instance);
end;

function abConstructTCachePolicyFactory: TObject;
begin
  Result := TCachePolicyFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCachePolicyFactory, 'org.allbinary.logic.util.cache.CachePolicyFactory', @abConstructTCachePolicyFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCachePolicyFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.util.cache.CachePolicyFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

