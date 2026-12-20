{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input.form
unit AdvancedRTSGameLayerPositionFinder;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LayerPositionFinderInterface, AllBinaryLayer, GeographicMapCellPosition;

type
  {AB:TYPES}
  TAdvancedRTSGameLayerPositionFinder = class(TInterfacedObject, ILayerPositionFinderInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAdvancedRTSGameLayerPositionFinder;
    class function abRead_instance: TAdvancedRTSGameLayerPositionFinder; static;
    class property instance: TAdvancedRTSGameLayerPositionFinder read abRead_instance;
    function JavaObject: TObject;
        class function getInstance: TAdvancedRTSGameLayerPositionFinder; static;
        constructor Create;
        function getLayerInterface(geographicMapCellPosition_: TGeographicMapCellPosition): TAllBinaryLayer; virtual;
  end;

implementation
uses
  WaypointCellPositionHistory, DropCellPositionHistory;


{AB:CODE}
class procedure TAdvancedRTSGameLayerPositionFinder.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAdvancedRTSGameLayerPositionFinder.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAdvancedRTSGameLayerPositionFinder.abRead_instance: TAdvancedRTSGameLayerPositionFinder;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TAdvancedRTSGameLayerPositionFinder.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TAdvancedRTSGameLayerPositionFinder.getInstance: TAdvancedRTSGameLayerPositionFinder;
begin
        Exit(TAdvancedRTSGameLayerPositionFinder.instance);
end;
    

constructor TAdvancedRTSGameLayerPositionFinder.Create;
begin
    inherited Create;
end;
    

function TAdvancedRTSGameLayerPositionFinder.getLayerInterface(geographicMapCellPosition_: TGeographicMapCellPosition): TAllBinaryLayer;
var
  layerInterface: TAllBinaryLayer;
begin
        layerInterface := TDropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition_);
        if (layerInterface) = (TAllBinaryLayer.NULL_ALLBINARY_LAYER) then begin
            layerInterface := TWaypointCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition_);
        end;
        Exit(layerInterface);
end;

function abConstructTAdvancedRTSGameLayerPositionFinder: TObject;
begin
  Result := TAdvancedRTSGameLayerPositionFinder.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAdvancedRTSGameLayerPositionFinder, 'org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder', @abConstructTAdvancedRTSGameLayerPositionFinder);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAdvancedRTSGameLayerPositionFinder.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

