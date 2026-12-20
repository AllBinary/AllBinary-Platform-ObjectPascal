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
// package org.allbinary.game.input
unit RTSGameLayerPositionFinder;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayer, GeographicMapCellPosition, LayerPositionFinderInterface;

type
  {AB:TYPES}
  TRTSGameLayerPositionFinder = class(TInterfacedObject, ILayerPositionFinderInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRTSGameLayerPositionFinder;
    class function abRead_instance: TRTSGameLayerPositionFinder; static;
    class property instance: TRTSGameLayerPositionFinder read abRead_instance;
    function JavaObject: TObject;
        class function getInstance: TRTSGameLayerPositionFinder; static;
        constructor Create;
        function getLayerInterface(geographicMapCellPosition_: TGeographicMapCellPosition): TAllBinaryLayer; virtual;
  end;

implementation
uses
  DropCellPositionHistory;


{AB:CODE}
class procedure TRTSGameLayerPositionFinder.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRTSGameLayerPositionFinder.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRTSGameLayerPositionFinder.abRead_instance: TRTSGameLayerPositionFinder;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TRTSGameLayerPositionFinder.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TRTSGameLayerPositionFinder.getInstance: TRTSGameLayerPositionFinder;
begin
        Exit(TRTSGameLayerPositionFinder.instance);
end;
    

constructor TRTSGameLayerPositionFinder.Create;
begin
    inherited Create;
end;
    

function TRTSGameLayerPositionFinder.getLayerInterface(geographicMapCellPosition_: TGeographicMapCellPosition): TAllBinaryLayer;
begin
        Exit(TDropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition_));
end;

function abConstructTRTSGameLayerPositionFinder: TObject;
begin
  Result := TRTSGameLayerPositionFinder.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSGameLayerPositionFinder, 'org.allbinary.game.input.RTSGameLayerPositionFinder', @abConstructTRTSGameLayerPositionFinder);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRTSGameLayerPositionFinder.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.RTSGameLayerPositionFinder', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

