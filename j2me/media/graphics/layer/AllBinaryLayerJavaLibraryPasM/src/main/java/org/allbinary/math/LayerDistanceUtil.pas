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
// package org.allbinary.math
unit LayerDistanceUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GPoint, AllBinaryLayer, MathUtil;

type
  {AB:TYPES}
  TLayerDistanceUtil = class(TObject)
  public
    mathUtil: TMathUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLayerDistanceUtil;
    class function abRead_instance: TLayerDistanceUtil; static;
    class property instance: TLayerDistanceUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TLayerDistanceUtil; static;
        function getDistance(layerInterface: TAllBinaryLayer; layerInterface2: TAllBinaryLayer): Integer; virtual;
        function getDistance3D(layerInterface: TAllBinaryLayer; layerInterface2: TAllBinaryLayer): Integer; virtual;
        function getDistanceAt(layerInterface: TAllBinaryLayer; point: TGPoint): Integer; virtual;
  end;

implementation

{AB:CODE}

procedure TLayerDistanceUtil.InitFields;
begin
  Self.mathUtil := TMathUtil.getInstance();
end;
class procedure TLayerDistanceUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLayerDistanceUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLayerDistanceUtil.abRead_instance: TLayerDistanceUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLayerDistanceUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TLayerDistanceUtil.getInstance: TLayerDistanceUtil;
begin
        Exit(TLayerDistanceUtil.instance);
end;
    

function TLayerDistanceUtil.getDistance(layerInterface: TAllBinaryLayer; layerInterface2: TAllBinaryLayer): Integer;
var
  dx: Integer;
  dy: Integer;
begin
        dx := (((layerInterface.getXP()) + (layerInterface.getHalfWidth()))) - (((layerInterface2.getXP()) + (layerInterface2.getHalfWidth())));
        dy := (((layerInterface.getYP()) + (layerInterface.getHalfHeight()))) - (((layerInterface2.getYP()) + (layerInterface2.getHalfHeight())));
        Exit(Integer(TJava.ToIntegral(Self.mathUtil.sqrt((((dx) * (dx))) + (((dy) * (dy)))))));
end;
    

function TLayerDistanceUtil.getDistance3D(layerInterface: TAllBinaryLayer; layerInterface2: TAllBinaryLayer): Integer;
var
  dx: Integer;
  dy: Integer;
  dz: Integer;
begin
        dx := (((layerInterface.getXP()) + (layerInterface.getHalfWidth()))) - (((layerInterface2.getXP()) + (layerInterface2.getHalfWidth())));
        dy := (((layerInterface.getYP()) + (layerInterface.getHalfHeight()))) - (((layerInterface2.getYP()) + (layerInterface2.getHalfHeight())));
        dz := (((layerInterface.getZP()) + (layerInterface.getHalfDepth()))) - (((layerInterface2.getZP()) + (layerInterface2.getHalfDepth())));
        Exit(Integer(TJava.ToIntegral(Self.mathUtil.sqrt(((((dx) * (dx))) + (((dy) * (dy)))) + (((dz) * (dz)))))));
end;
    

function TLayerDistanceUtil.getDistanceAt(layerInterface: TAllBinaryLayer; point: TGPoint): Integer;
var
  dx: Integer;
  dy: Integer;
begin
        dx := (layerInterface.getXP()) - (point.getX());
        dy := (layerInterface.getYP()) - (point.getY());
        Exit(Integer(TJava.ToIntegral(Self.mathUtil.sqrt((((dx) * (dx))) + (((dy) * (dy)))))));
end;

function abConstructTLayerDistanceUtil: TObject;
begin
  Result := TLayerDistanceUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLayerDistanceUtil, 'org.allbinary.math.LayerDistanceUtil', @abConstructTLayerDistanceUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLayerDistanceUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.math.LayerDistanceUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

