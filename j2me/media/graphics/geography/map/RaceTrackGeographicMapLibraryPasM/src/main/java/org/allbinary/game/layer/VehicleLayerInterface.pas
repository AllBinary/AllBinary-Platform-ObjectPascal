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
// package org.allbinary.game.layer
unit VehicleLayerInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, RotationAnimation, LayerInterface, BasicDecimal, GeographicMapCellHistory, GeographicMapCellPositionTracking, VehicleProperties, VehiclePropertiesCompositeInterface;

type
  {AB:TYPES}
  IVehicleLayerInterface = interface(ILayerInterface) ['IVehicleLayerInterface']
        function getGameKeyEventList: TBasicArrayList;
        function getSpeedBasicDecimal: TBasicDecimal;
        function isReadyForExplosion: Boolean;
        function getRotationAnimationInterface: TRotationAnimation;
        procedure setRotationAnimationInterface(animationInterface: TRotationAnimation);
        function isDestroyed: Boolean;
        function isFinish: Boolean;
        function getFinalPosition: Integer;
        procedure handleFinish;
        function getGeographicMapCellPositionTracking: TGeographicMapCellPositionTracking;
        function getGeographicMapCellHistoryArray: TArray<TGeographicMapCellHistory>;
        procedure setGeographicMapCellHistoryArray(geographicMapCellHistory: TArray<TGeographicMapCellHistory>);
        function getVehicleProperties: TVehicleProperties; overload;
  end;
  TVehicleLayerInterface = IVehicleLayerInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

