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
// package org.allbinary.game.layer.pickup
unit CountedPickedUpLayerInterfaceFactoryPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList;

type
  {AB:TYPES}
  TCountedPickedUpLayerInterfaceFactoryPool = class(TObject)
  public
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TCountedPickedUpLayerInterfaceFactoryPool;
    class function abRead_SINGLETON: TCountedPickedUpLayerInterfaceFactoryPool; static;
    class property SINGLETON: TCountedPickedUpLayerInterfaceFactoryPool read abRead_SINGLETON write abValue_SINGLETON;
    procedure InitFields;
        constructor Create;
        function getList: TBasicArrayList; virtual;
        class function getInstance: TCountedPickedUpLayerInterfaceFactoryPool; static;
        class procedure init; static;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TCountedPickedUpLayerInterfaceFactoryPool.InitFields;
begin
  
end;
class procedure TCountedPickedUpLayerInterfaceFactoryPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TCountedPickedUpLayerInterfaceFactoryPool.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCountedPickedUpLayerInterfaceFactoryPool.abRead_SINGLETON: TCountedPickedUpLayerInterfaceFactoryPool;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TCountedPickedUpLayerInterfaceFactoryPool.Create;
begin
    inherited Create;
    InitFields;
        Self.list := TBasicArrayListD.Create();
end;
    

function TCountedPickedUpLayerInterfaceFactoryPool.getList: TBasicArrayList;
begin
        Exit(Self.list);
end;
    

class function TCountedPickedUpLayerInterfaceFactoryPool.getInstance: TCountedPickedUpLayerInterfaceFactoryPool;
begin
        Exit(TCountedPickedUpLayerInterfaceFactoryPool.SINGLETON);
end;
    

class procedure TCountedPickedUpLayerInterfaceFactoryPool.init;
begin
        TCountedPickedUpLayerInterfaceFactoryPool.SINGLETON := TCountedPickedUpLayerInterfaceFactoryPool.Create();
end;

function abConstructTCountedPickedUpLayerInterfaceFactoryPool: TObject;
begin
  Result := TCountedPickedUpLayerInterfaceFactoryPool.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCountedPickedUpLayerInterfaceFactoryPool, 'org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool', @abConstructTCountedPickedUpLayerInterfaceFactoryPool);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCountedPickedUpLayerInterfaceFactoryPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

