{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit NullRTSLayer;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameNotificationHud, DestroyedEvent, PlayerGameInput, RTSFormInput, Capital, ScrollSelectionForm, AllBinaryLayerManager, AllBinaryEventObject, Sound, PlayerOwnedRTSLayers, NullPathFindingLayer, RTSPlayerLayerInterface, BuildMenuCompositeInterface, DestroyableInterface, DestroyedEventListenerInterface, EventListenerInterface, GameInputInterface, GameKeyEventSourceInterface, GameNotificationHudCompositeInterface, GroupInterfaceCompositeInterface, NamedInterface, PathFindingLayerInterface, PlayerGameInputCompositeInterface, TickableInterface, WaypointLayerInterface;

type
  {AB:TYPES}
  TNullRTSLayer = class(TNullPathFindingLayer, IRTSPlayerLayerInterface, IBuildMenuCompositeInterface, IDestroyableInterface, IDestroyedEventListenerInterface, IEventListenerInterface, IGameInputInterface, IGameKeyEventSourceInterface, IGameNotificationHudCompositeInterface, IGroupInterfaceCompositeInterface, INamedInterface, IPathFindingLayerInterface, IPlayerGameInputCompositeInterface, ITickableInterface, IWaypointLayerInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_RTS_LAYER: TNullRTSLayer;
    class function abRead_NULL_RTS_LAYER: TNullRTSLayer; static;
    class property NULL_RTS_LAYER: TNullRTSLayer read abRead_NULL_RTS_LAYER;
    function JavaObject: TObject;
    constructor Create;
        function getName: string; override;
        procedure processInput(layerManager: TAllBinaryLayerManager); virtual;
        procedure initInputProcessors; virtual;
        function getGameNotificationHud: TGameNotificationHud; virtual;
        function getCurrentScrollSelectionForm: TScrollSelectionForm; virtual;
        procedure setCurrentScrollSelectionForm(currentScrollSelectionForm: TScrollSelectionForm); virtual;
        function getBuildingScrollSelectionForm: TScrollSelectionForm; virtual;
        function getPlayerGameInput: TPlayerGameInput; virtual;
        procedure onEvent(eventObject: TAllBinaryEventObject); virtual;
        procedure onDestroyed(destroyedEvent_: TDestroyedEvent); virtual;
        procedure processTick(allBinaryLayerManager_: TAllBinaryLayerManager); virtual;
        function getCapital: TCapital; virtual;
        function getRTSFormInput: TRTSFormInput; virtual;
        procedure add(sound_: TSound); virtual;
        function getPlayerOwnedRTSLayers: TPlayerOwnedRTSLayers; virtual;
        function implmentsArtificialIntelligenceCompositeInterface: Boolean; virtual;
  end;

implementation
uses
  NullRTSFormInputFactory;


{AB:CODE}
class procedure TNullRTSLayer.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_RTS_LAYER := TNullRTSLayer.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullRTSLayer.abRead_NULL_RTS_LAYER: TNullRTSLayer;
begin
  abInitStatics();
  Result := abValue_NULL_RTS_LAYER;
end;


function TNullRTSLayer.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullRTSLayer.Create;
begin
  inherited Create;
end;
    

function TNullRTSLayer.getName: string;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullRTSLayer.processInput(layerManager: TAllBinaryLayerManager);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullRTSLayer.initInputProcessors;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.getGameNotificationHud: TGameNotificationHud;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.getCurrentScrollSelectionForm: TScrollSelectionForm;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullRTSLayer.setCurrentScrollSelectionForm(currentScrollSelectionForm: TScrollSelectionForm);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.getBuildingScrollSelectionForm: TScrollSelectionForm;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.getPlayerGameInput: TPlayerGameInput;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullRTSLayer.onEvent(eventObject: TAllBinaryEventObject);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullRTSLayer.onDestroyed(destroyedEvent_: TDestroyedEvent);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TNullRTSLayer.processTick(allBinaryLayerManager_: TAllBinaryLayerManager);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.getCapital: TCapital;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.getRTSFormInput: TRTSFormInput;
begin
        Exit(TNullRTSFormInputFactory.getInstance());
end;
    

procedure TNullRTSLayer.add(sound_: TSound);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.getPlayerOwnedRTSLayers: TPlayerOwnedRTSLayers;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullRTSLayer.implmentsArtificialIntelligenceCompositeInterface: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTNullRTSLayer: TObject;
begin
  Result := TNullRTSLayer.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullRTSLayer, 'org.allbinary.game.layer.NullRTSLayer', @abConstructTNullRTSLayer);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullRTSLayer.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.NullRTSLayer', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

