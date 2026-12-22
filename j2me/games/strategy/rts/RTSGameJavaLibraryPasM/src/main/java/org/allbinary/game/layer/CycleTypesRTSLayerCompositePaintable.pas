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
// AB:CYCLE TYPES RTSLayerCompositePaintable UpgradableRTSLayerHudPaintable
// The units RTSLayerCompositePaintable UpgradableRTSLayerHudPaintable use each other in their interface sections, so their types are declared together here.
unit CycleTypesRTSLayerCompositePaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, Paintable, RTSLayer, CollidableDestroyableDamageableLayer, SelectionHudPaintable;

type
  { Forward declarations like C++ so the cycle members can refer to each other }
  TRTSLayerCompositePaintable = class;
  TUpgradableRTSLayerHudPaintable = class;
  {AB:TYPES}
  { RTSLayerCompositePaintable }
  TRTSLayerCompositePaintable = class(TPaintable)
  public
    upgradeCost: string;
    downGradeCost: string;
    UPGRADE: string;
    DOWNGRADE: string;
    upgradableRTSLayerHudPaintable: TUpgradableRTSLayerHudPaintable;
    procedure InitFields;
        constructor Create(upgradableRTSLayerHudPaintable_: TUpgradableRTSLayerHudPaintable);
        procedure update(rtsLayer_: TRTSLayer); virtual;
        procedure paint(graphics_: TGraphics); override;
        procedure setUpgradeCost(upgradeCost: string); virtual;
        function getUpgradeCost: string; virtual;
        procedure setDownGradeCost(downGradeCost: string); virtual;
        function getDownGradeCost: string; virtual;
  end;

  { UpgradableRTSLayerHudPaintable }
  TUpgradableRTSLayerHudPaintable = class(TSelectionHudPaintable)
  public
    PERCENT: string;
    rtsLayer: TCollidableDestroyableDamageableLayer;
    costY: Integer;
    costY1: Integer;
    percentCompleteX2: Integer;
    rtsLayerCompositePaintableLateInit: TRTSLayerCompositePaintable;
    charHeight: Integer;
    charWidth: Integer;
    percentComplete: Integer;
    percentCompleteX: Integer;
    percentCompleteArray: TArray<WideChar>;
    currentTotalDigits: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TUpgradableRTSLayerHudPaintable;
    class function abRead_instance: TUpgradableRTSLayerHudPaintable; static;
    class property instance: TUpgradableRTSLayerHudPaintable read abRead_instance;
    procedure InitFields;
        class function getInstance: TUpgradableRTSLayerHudPaintable; static;
        constructor Create;
        procedure updateMeasurement(graphics_: TGraphics); override;
        procedure update; override;
        procedure updateSelectionInfo; override;
        procedure updateInfo; override;
        procedure paint(graphics_: TGraphics); override;
        procedure setRtsLayer(rtsLayer_: TRTSLayer); virtual;
        function getRtsLayer: TCollidableDestroyableDamageableLayer; virtual;
  end;


implementation
uses
  StringUtil, StringMaker, UpgradableWideRTSLayerPaintable, Font, CharArrayFactory, DisplayInfoSingleton, MyFontProcessor, CommonButtons;


{AB:CODE}

procedure TRTSLayerCompositePaintable.InitFields;
begin
  Self.upgradeCost := TStringUtil.getInstance().EMPTY_STRING;
  Self.downGradeCost := TStringUtil.getInstance().EMPTY_STRING;
  Self.UPGRADE := 'Up: $';
  Self.DOWNGRADE := 'Down: $-';
  
end;
    

constructor TRTSLayerCompositePaintable.Create(upgradableRTSLayerHudPaintable_: TUpgradableRTSLayerHudPaintable);
begin
    inherited Create;
    InitFields;
        Self.upgradableRTSLayerHudPaintable := upgradableRTSLayerHudPaintable_;
end;
    

procedure TRTSLayerCompositePaintable.update(rtsLayer_: TRTSLayer);
var
  abT1: TStringMaker;
  abT2: TStringMaker;
begin
        abT1 := nil;
        abT2 := nil;
    try
        if rtsLayer_.isUpgradeable() then begin
            Self.setUpgradeCost(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(Self.UPGRADE).appendint(Integer(TJava.ToIntegral(rtsLayer_.getUpgradeCost()))).toString());
        end else begin
            Self.setUpgradeCost(TStringUtil.getInstance().EMPTY_STRING);
        end;
        if rtsLayer_.isDowngradeable() then begin
            Self.setDownGradeCost(TJava.Assign<TStringMaker>(abT2, TStringMaker.Create()).append(Self.DOWNGRADE).appendint(Integer(TJava.ToIntegral(rtsLayer_.getDowngradeCost()))).toString());
        end else begin
            Self.setDownGradeCost(TStringUtil.getInstance().EMPTY_STRING);
        end;
    finally
        abT1.Free;
        abT2.Free;
    end;
end;
    

procedure TRTSLayerCompositePaintable.paint(graphics_: TGraphics);
begin
        graphics_.drawString(Self.getDownGradeCost(), Self.upgradableRTSLayerHudPaintable.textX, Self.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics_.drawString(Self.getUpgradeCost(), Self.upgradableRTSLayerHudPaintable.textX, Self.upgradableRTSLayerHudPaintable.costY, 0);
end;
    

procedure TRTSLayerCompositePaintable.setUpgradeCost(upgradeCost: string);
begin
        Self.upgradeCost := upgradeCost;
end;
    

function TRTSLayerCompositePaintable.getUpgradeCost: string;
begin
        Exit(Self.upgradeCost);
end;
    

procedure TRTSLayerCompositePaintable.setDownGradeCost(downGradeCost: string);
begin
        Self.downGradeCost := downGradeCost;
end;
    

function TRTSLayerCompositePaintable.getDownGradeCost: string;
begin
        Exit(Self.downGradeCost);
end;


procedure TUpgradableRTSLayerHudPaintable.InitFields;
begin
  Self.PERCENT := '%';
  Self.rtsLayer := TCollidableDestroyableDamageableLayer.getNullInstance();
  
  
  
  
  
  
  
  
  Self.percentCompleteArray := TCharArrayFactory.getInstance().getZeroCharArray();
  
end;
class procedure TUpgradableRTSLayerHudPaintable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TUpgradableRTSLayerHudPaintable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TUpgradableRTSLayerHudPaintable.abRead_instance: TUpgradableRTSLayerHudPaintable;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TUpgradableRTSLayerHudPaintable.getInstance: TUpgradableRTSLayerHudPaintable;
begin
        Exit(TUpgradableRTSLayerHudPaintable.instance);
end;
    

constructor TUpgradableRTSLayerHudPaintable.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TUpgradableRTSLayerHudPaintable.updateMeasurement(graphics_: TGraphics);
var
  font_: TFont;
begin
        inherited updateMeasurement(graphics_);
        font_ := graphics_.getFont();
        Self.charHeight := font_.getHeight();
        Self.charWidth := TMyFontProcessor.defaultCharWidth(font_);
end;
    

procedure TUpgradableRTSLayerHudPaintable.update;
var
  commonButtons_: TCommonButtons;
  displayInfoSingleton_: TDisplayInfoSingleton;
begin
        inherited update();
        commonButtons_ := TCommonButtons.getInstance();
        Self.costY := ((Self.y) + (commonButtons_.STANDARD_BUTTON_SIZE));
        Self.costY1 := (((Self.y) + (commonButtons_.STANDARD_BUTTON_SIZE)) - (Self.charHeight));
        Self.percentCompleteX2 := ((Self.imageX) + (commonButtons_.STANDARD_BUTTON_SIZE)) - (Self.charWidth);
        displayInfoSingleton_ := TDisplayInfoSingleton.getInstance();
        if (displayInfoSingleton_.getLastWidth()) > (320) then begin
            Self.rtsLayerCompositePaintableLateInit := TUpgradableWideRTSLayerPaintable.Create(Self);
        end else begin
            Self.rtsLayerCompositePaintableLateInit := TRTSLayerCompositePaintable.Create(Self);
        end;
end;
    

procedure TUpgradableRTSLayerHudPaintable.updateSelectionInfo;
var
  rtsLayer_: TRTSLayer;
begin
        rtsLayer_ := TRTSLayer(TJava.ToObject(Self.getRtsLayer()));
        Self.rtsLayerCompositePaintableLateInit.update(rtsLayer_);
        Self.setAnimationInterface(rtsLayer_.getVerticleBuildAnimationInterface());
        Self.setName(rtsLayer_.getName());
end;
    

procedure TUpgradableRTSLayerHudPaintable.updateInfo;
var
  rtsLayer_: TRTSLayer;
begin
        rtsLayer_ := TRTSLayer(TJava.ToObject(Self.getRtsLayer()));
        Self.percentComplete := rtsLayer_.getPercentComplete();
        if (Self.percentComplete) < (10) then begin
            Self.percentCompleteX := 32;
        end else if (Self.percentComplete) < (100) then begin
            Self.percentCompleteX := 24;
        end else begin
            Self.percentCompleteX := 16;
        end;
        Self.percentCompleteArray := Self.getPrimitiveLongUtil().getCharArray(Self.percentComplete);
        Self.currentTotalDigits := Self.getPrimitiveLongUtil().getCurrentTotalDigits();
end;
    

procedure TUpgradableRTSLayerHudPaintable.paint(graphics_: TGraphics);
begin
        inherited paint(graphics_);
        Self.rtsLayerCompositePaintableLateInit.paint(graphics_);
        graphics_.drawChars(Self.percentCompleteArray, 0, Self.currentTotalDigits, (Self.imageX) + (Self.percentCompleteX), Self.costY, 0);
        graphics_.drawString(Self.PERCENT, Self.percentCompleteX2, Self.costY, 0);
        Self.getAnimationInterface().paintXY(graphics_, Self.imageX, Self.y);
end;
    

procedure TUpgradableRTSLayerHudPaintable.setRtsLayer(rtsLayer_: TRTSLayer);
begin
        Self.rtsLayer := rtsLayer_;
end;
    

function TUpgradableRTSLayerHudPaintable.getRtsLayer: TCollidableDestroyableDamageableLayer;
begin
        Exit(Self.rtsLayer);
end;

function abConstructTUpgradableRTSLayerHudPaintable: TObject;
begin
  Result := TUpgradableRTSLayerHudPaintable.Create;
end;


initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSLayerCompositePaintable, 'org.allbinary.game.layer.RTSLayerCompositePaintable', nil);
  TJava.ClinitRan;
  TJava.RegisterJavaType(TUpgradableRTSLayerHudPaintable, 'org.allbinary.game.layer.UpgradableRTSLayerHudPaintable', @abConstructTUpgradableRTSLayerHudPaintable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TUpgradableRTSLayerHudPaintable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.UpgradableRTSLayerHudPaintable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.
