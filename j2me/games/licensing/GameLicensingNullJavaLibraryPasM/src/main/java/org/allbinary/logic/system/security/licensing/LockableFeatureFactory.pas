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
unit LockableFeatureFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList;

type
  {AB:TYPES}
  TLockableFeatureFactory = class(TObject)
  public
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLockableFeatureFactory;
    class function abRead_instance: TLockableFeatureFactory; static;
    class property instance: TLockableFeatureFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TLockableFeatureFactory; static;
        function getList: TBasicArrayList; virtual;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TLockableFeatureFactory.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
end;
class procedure TLockableFeatureFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLockableFeatureFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLockableFeatureFactory.abRead_instance: TLockableFeatureFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLockableFeatureFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TLockableFeatureFactory.getInstance: TLockableFeatureFactory;
begin
        Exit(TLockableFeatureFactory.instance);
end;
    

function TLockableFeatureFactory.getList: TBasicArrayList;
begin
        Exit(Self.list);
end;

function abConstructTLockableFeatureFactory: TObject;
begin
  Result := TLockableFeatureFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLockableFeatureFactory, 'org.allbinary.logic.system.security.licensing.LockableFeatureFactory', @abConstructTLockableFeatureFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLockableFeatureFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.security.licensing.LockableFeatureFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

