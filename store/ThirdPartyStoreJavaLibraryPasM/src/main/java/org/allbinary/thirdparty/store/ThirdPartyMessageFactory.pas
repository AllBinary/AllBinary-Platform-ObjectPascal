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
// package org.allbinary.thirdparty.store
unit ThirdPartyMessageFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TThirdPartyMessageFactory = class(TObject)
  public
    AUTHORIZED: string;
    NOT_AUTHORIZED: string;
    LINKAGE_ERROR: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TThirdPartyMessageFactory;
    class function abRead_instance: TThirdPartyMessageFactory; static;
    class property instance: TThirdPartyMessageFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TThirdPartyMessageFactory; static;
  end;

implementation

{AB:CODE}

procedure TThirdPartyMessageFactory.InitFields;
begin
  Self.AUTHORIZED := 'Authorized';
  Self.NOT_AUTHORIZED := 'Not Authorized';
  Self.LINKAGE_ERROR := 'Linkage Error';
end;
class procedure TThirdPartyMessageFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TThirdPartyMessageFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TThirdPartyMessageFactory.abRead_instance: TThirdPartyMessageFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TThirdPartyMessageFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TThirdPartyMessageFactory.getInstance: TThirdPartyMessageFactory;
begin
        Exit(TThirdPartyMessageFactory.instance);
end;

function abConstructTThirdPartyMessageFactory: TObject;
begin
  Result := TThirdPartyMessageFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TThirdPartyMessageFactory, 'org.allbinary.thirdparty.store.ThirdPartyMessageFactory', @abConstructTThirdPartyMessageFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TThirdPartyMessageFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thirdparty.store.ThirdPartyMessageFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

