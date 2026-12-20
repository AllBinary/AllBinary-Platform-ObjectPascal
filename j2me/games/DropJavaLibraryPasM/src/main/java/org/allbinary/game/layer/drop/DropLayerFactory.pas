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
// package org.allbinary.game.layer.drop
unit DropLayerFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PickedUpLayerInterfaceFactoryInterface, BasicArrayList, BasicArrayListUtil;

type
  {AB:TYPES}
  TDropLayerFactory = class(TObject)
  public
    list: TBasicArrayList;
    basicArrayListUtil: TBasicArrayListUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_DROP_LAYER_FACTORY: TDropLayerFactory;
    class function abRead_DROP_LAYER_FACTORY: TDropLayerFactory; static;
    class property DROP_LAYER_FACTORY: TDropLayerFactory read abRead_DROP_LAYER_FACTORY;
    procedure InitFields;
        constructor Create;
        procedure clear; virtual;
        class function getInstance: TDropLayerFactory; static;
        function getSize: Integer; virtual;
        function getRandomInstance: IPickedUpLayerInterfaceFactoryInterface; virtual;
        procedure add(layerInterfaceFactoryInterface: IPickedUpLayerInterfaceFactoryInterface); virtual;
        function getList: TBasicArrayList; virtual;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TDropLayerFactory.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
  Self.basicArrayListUtil := TBasicArrayListUtil.getInstance();
end;
class procedure TDropLayerFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_DROP_LAYER_FACTORY := TDropLayerFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDropLayerFactory.abRead_DROP_LAYER_FACTORY: TDropLayerFactory;
begin
  abInitStatics();
  Result := abValue_DROP_LAYER_FACTORY;
end;

    

constructor TDropLayerFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TDropLayerFactory.clear;
begin
        Self.list.clear();
end;
    

class function TDropLayerFactory.getInstance: TDropLayerFactory;
begin
        Exit(TDropLayerFactory.DROP_LAYER_FACTORY);
end;
    

function TDropLayerFactory.getSize: Integer;
begin
        Exit(Self.list.size());
end;
    

function TDropLayerFactory.getRandomInstance: IPickedUpLayerInterfaceFactoryInterface;
begin
        Exit((TJava.ToObject(Self.basicArrayListUtil.getRandom(Self.list)) as IPickedUpLayerInterfaceFactoryInterface));
end;
    

procedure TDropLayerFactory.add(layerInterfaceFactoryInterface: IPickedUpLayerInterfaceFactoryInterface);
begin
        Self.list.add(TJava.ToObject(layerInterfaceFactoryInterface));
end;
    

function TDropLayerFactory.getList: TBasicArrayList;
begin
        Exit(Self.list);
end;

function abConstructTDropLayerFactory: TObject;
begin
  Result := TDropLayerFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDropLayerFactory, 'org.allbinary.game.layer.drop.DropLayerFactory', @abConstructTDropLayerFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDropLayerFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.drop.DropLayerFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

