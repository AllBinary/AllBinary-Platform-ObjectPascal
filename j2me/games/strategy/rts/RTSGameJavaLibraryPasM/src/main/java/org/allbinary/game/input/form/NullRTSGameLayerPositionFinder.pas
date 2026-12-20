{
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input.form
unit NullRTSGameLayerPositionFinder;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LayerPositionFinderInterface, AllBinaryLayer, GeographicMapCellPosition;

type
  {AB:TYPES}
  TNullRTSGameLayerPositionFinder = class(TInterfacedObject, ILayerPositionFinderInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNullRTSGameLayerPositionFinder;
    class function abRead_instance: TNullRTSGameLayerPositionFinder; static;
    class property instance: TNullRTSGameLayerPositionFinder read abRead_instance;
    function JavaObject: TObject;
        class function getInstance: TNullRTSGameLayerPositionFinder; static;
        constructor Create;
        function getLayerInterface(geographicMapCellPosition_: TGeographicMapCellPosition): TAllBinaryLayer; virtual;
  end;

implementation
uses
  DropCellPositionHistory;


{AB:CODE}
class procedure TNullRTSGameLayerPositionFinder.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNullRTSGameLayerPositionFinder.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullRTSGameLayerPositionFinder.abRead_instance: TNullRTSGameLayerPositionFinder;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TNullRTSGameLayerPositionFinder.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TNullRTSGameLayerPositionFinder.getInstance: TNullRTSGameLayerPositionFinder;
begin
        Exit(TNullRTSGameLayerPositionFinder.instance);
end;
    

constructor TNullRTSGameLayerPositionFinder.Create;
begin
    inherited Create;
end;
    

function TNullRTSGameLayerPositionFinder.getLayerInterface(geographicMapCellPosition_: TGeographicMapCellPosition): TAllBinaryLayer;
var
  layerInterface: TAllBinaryLayer;
begin
        layerInterface := TDropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition_);
        Exit(layerInterface);
end;

function abConstructTNullRTSGameLayerPositionFinder: TObject;
begin
  Result := TNullRTSGameLayerPositionFinder.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullRTSGameLayerPositionFinder, 'org.allbinary.game.input.form.NullRTSGameLayerPositionFinder', @abConstructTNullRTSGameLayerPositionFinder);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullRTSGameLayerPositionFinder.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.form.NullRTSGameLayerPositionFinder', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

