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
// package org.allbinary.media.graphics.geography.map.racetrack.drop
unit RaceTrackAdjacentDropLayerFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, BasicArrayListUtil, LayerInterfaceFactoryInterface;

type
  {AB:TYPES}
  TRaceTrackAdjacentDropLayerFactory = class(TObject)
  public
    list: TBasicArrayList;
    basicArrayListUtil: TBasicArrayListUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_DROP_LAYER_FACTORY: TRaceTrackAdjacentDropLayerFactory;
    class function abRead_DROP_LAYER_FACTORY: TRaceTrackAdjacentDropLayerFactory; static;
    class property DROP_LAYER_FACTORY: TRaceTrackAdjacentDropLayerFactory read abRead_DROP_LAYER_FACTORY write abValue_DROP_LAYER_FACTORY;
    procedure InitFields;
        constructor Create;
        procedure clear; virtual;
        class function getInstance: TRaceTrackAdjacentDropLayerFactory; static;
        function getSize: Integer; virtual;
        function getRandomInstance: ILayerInterfaceFactoryInterface; virtual;
        procedure add(layerInterfaceFactoryInterface_: ILayerInterfaceFactoryInterface); virtual;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TRaceTrackAdjacentDropLayerFactory.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
  Self.basicArrayListUtil := TBasicArrayListUtil.getInstance();
end;
class procedure TRaceTrackAdjacentDropLayerFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_DROP_LAYER_FACTORY := TRaceTrackAdjacentDropLayerFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRaceTrackAdjacentDropLayerFactory.abRead_DROP_LAYER_FACTORY: TRaceTrackAdjacentDropLayerFactory;
begin
  abInitStatics();
  Result := abValue_DROP_LAYER_FACTORY;
end;

    

constructor TRaceTrackAdjacentDropLayerFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TRaceTrackAdjacentDropLayerFactory.clear;
begin
        Self.list.clear();
end;
    

class function TRaceTrackAdjacentDropLayerFactory.getInstance: TRaceTrackAdjacentDropLayerFactory;
begin
        Exit(TRaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY);
end;
    

function TRaceTrackAdjacentDropLayerFactory.getSize: Integer;
begin
        Exit(Self.list.size());
end;
    

function TRaceTrackAdjacentDropLayerFactory.getRandomInstance: ILayerInterfaceFactoryInterface;
begin
        Exit((TJava.ToObject(Self.basicArrayListUtil.getRandom(Self.list)) as ILayerInterfaceFactoryInterface));
end;
    

procedure TRaceTrackAdjacentDropLayerFactory.add(layerInterfaceFactoryInterface_: ILayerInterfaceFactoryInterface);
begin
        Self.list.add(TJava.ToObject(layerInterfaceFactoryInterface_));
end;

function abConstructTRaceTrackAdjacentDropLayerFactory: TObject;
begin
  Result := TRaceTrackAdjacentDropLayerFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRaceTrackAdjacentDropLayerFactory, 'org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory', @abConstructTRaceTrackAdjacentDropLayerFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRaceTrackAdjacentDropLayerFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

