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
// package org.allbinary.game.input
unit PlatformInputMappingFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PersistentInputMapping, LogUtil;

type
  {AB:TYPES}
  TPlatformInputMappingFactory = class(TObject)
  public
    logUtil: TLogUtil;
    inputToGameKeyMapping: TPersistentInputMapping;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPlatformInputMappingFactory;
    class function abRead_instance: TPlatformInputMappingFactory; static;
    class property instance: TPlatformInputMappingFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPlatformInputMappingFactory; static;
        function getPersistentInputMappingInstance: TPersistentInputMapping; virtual;
  end;

implementation
uses
  MotionLaptopGameInputMapping, CommonStrings;


{AB:CODE}

procedure TPlatformInputMappingFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.inputToGameKeyMapping := TPersistentInputMapping.getNullInstance();
end;
class procedure TPlatformInputMappingFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPlatformInputMappingFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlatformInputMappingFactory.abRead_instance: TPlatformInputMappingFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPlatformInputMappingFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPlatformInputMappingFactory.getInstance: TPlatformInputMappingFactory;
begin
        Exit(TPlatformInputMappingFactory.instance);
end;
    

function TPlatformInputMappingFactory.getPersistentInputMappingInstance: TPersistentInputMapping;
var
  commonStrings_: TCommonStrings;
begin
        try
            if TJava.ToObject(Self.inputToGameKeyMapping) = TJava.ToObject(TPersistentInputMapping.getNullInstance()) then begin
                Self.inputToGameKeyMapping := TMotionLaptopGameInputMapping.Create();
            end;
        except
            on e: SysUtils.Exception do begin
            commonStrings_ := TCommonStrings.getInstance();
            Self.logUtil.put(commonStrings_.EXCEPTION, TJava.Box(Self), commonStrings_.GET_INSTANCE, TJava.Box(e));
            end;
        end;
        Exit(Self.inputToGameKeyMapping);
end;

function abConstructTPlatformInputMappingFactory: TObject;
begin
  Result := TPlatformInputMappingFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlatformInputMappingFactory, 'org.allbinary.game.input.PlatformInputMappingFactory', @abConstructTPlatformInputMappingFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlatformInputMappingFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.PlatformInputMappingFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

