// Generated Code Do Not Modify
// package org.allbinary.game.layer.drop
unit PlacedLayerFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayerFactoryInterface, BasicArrayList, BasicArrayListUtil;

type
  {AB:TYPES}
  TPlacedLayerFactory = class(TObject)
  public
    list: TBasicArrayList;
    basicArrayListUtil: TBasicArrayListUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPlacedLayerFactory;
    class function abRead_instance: TPlacedLayerFactory; static;
    class property instance: TPlacedLayerFactory read abRead_instance;
    procedure InitFields;
        constructor Create;
        procedure clear; virtual;
        class function getInstance: TPlacedLayerFactory; static;
        function getSize: Integer; virtual;
        function getRandomInstance: IAllBinaryLayerFactoryInterface; virtual;
        procedure add(layerInterfaceFactoryInterface: IAllBinaryLayerFactoryInterface); virtual;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TPlacedLayerFactory.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
  Self.basicArrayListUtil := TBasicArrayListUtil.getInstance();
end;
class procedure TPlacedLayerFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPlacedLayerFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlacedLayerFactory.abRead_instance: TPlacedLayerFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

constructor TPlacedLayerFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TPlacedLayerFactory.clear;
begin
        Self.list.clear();
end;
    

class function TPlacedLayerFactory.getInstance: TPlacedLayerFactory;
begin
        Exit(TPlacedLayerFactory.instance);
end;
    

function TPlacedLayerFactory.getSize: Integer;
begin
        Exit(Self.list.size());
end;
    

function TPlacedLayerFactory.getRandomInstance: IAllBinaryLayerFactoryInterface;
begin
        Exit((TJava.ToObject(Self.basicArrayListUtil.getRandom(Self.list)) as IAllBinaryLayerFactoryInterface));
end;
    

procedure TPlacedLayerFactory.add(layerInterfaceFactoryInterface: IAllBinaryLayerFactoryInterface);
begin
        Self.list.add(TJava.ToObject(layerInterfaceFactoryInterface));
end;

function abConstructTPlacedLayerFactory: TObject;
begin
  Result := TPlacedLayerFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlacedLayerFactory, 'org.allbinary.game.layer.drop.PlacedLayerFactory', @abConstructTPlacedLayerFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlacedLayerFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.drop.PlacedLayerFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

