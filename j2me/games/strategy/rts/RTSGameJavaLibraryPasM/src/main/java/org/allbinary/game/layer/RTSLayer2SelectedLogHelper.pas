{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit RTSLayer2SelectedLogHelper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, PathFindingLayerInterface, RTSLayer2LogHelper;

type
  {AB:TYPES}
  TRTSLayer2SelectedLogHelper = class(TRTSLayer2LogHelper)
  public
    logUtil: TLogUtil;
    TRACK_TO_FIRE_OR_MOVE: string;
    BUILDING_CHASE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TRTSLayer2SelectedLogHelper;
    class function abRead_instanceC: TRTSLayer2SelectedLogHelper; static;
    class property instanceC: TRTSLayer2SelectedLogHelper read abRead_instanceC;
    procedure InitFields;
    constructor Create;
        class function getInstance: TRTSLayer2SelectedLogHelper; static;
        procedure steeringUp(pathFindingLayerInterface_: IPathFindingLayerInterface); override;
        procedure steeringFireOrStop(pathFindingLayerInterface_: IPathFindingLayerInterface); override;
        procedure buildingAbove(pathFindingLayerInterface_: IPathFindingLayerInterface); override;
        procedure buildingChaseLeft(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); override;
        procedure buildingChaseRight(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); override;
        procedure buildingDown(pathFindingLayerInterface_: IPathFindingLayerInterface); override;
        procedure buildingChaseDown(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); override;
        procedure buildingChaseUp(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer); override;
        procedure buildingLeft(pathFindingLayerInterface_: IPathFindingLayerInterface); overload; virtual;
        procedure buildingRight(pathFindingLayerInterface_: IPathFindingLayerInterface); overload; virtual;
  end;

implementation
uses
  StringMaker;


{AB:CODE}

procedure TRTSLayer2SelectedLogHelper.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.TRACK_TO_FIRE_OR_MOVE := 'trackTo:fireOrMove';
  Self.BUILDING_CHASE := 'buildingChase';
end;
class procedure TRTSLayer2SelectedLogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TRTSLayer2SelectedLogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRTSLayer2SelectedLogHelper.abRead_instanceC: TRTSLayer2SelectedLogHelper;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TRTSLayer2SelectedLogHelper.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TRTSLayer2SelectedLogHelper.getInstance: TRTSLayer2SelectedLogHelper;
begin
        Exit(TRTSLayer2SelectedLogHelper.instanceC);
end;
    

procedure TRTSLayer2SelectedLogHelper.steeringUp(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' steering - Up').toString(), TJava.Box(Self), Self.TRACK_TO_FIRE_OR_MOVE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.steeringFireOrStop(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' steering - Fire/All Stop').toString(), TJava.Box(Self), Self.TRACK_TO_FIRE_OR_MOVE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingAbove(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' Building Above').toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingChaseLeft(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' steering - Going Left: ').appendint(angle).toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingChaseRight(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' steering - Going Right: ').appendint(angle).toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingDown(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' Building Below').toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingChaseDown(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' steering - Going Down: ').appendint(angle).toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingChaseUp(pathFindingLayerInterface_: IPathFindingLayerInterface; angle: Integer);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' steering - Going Up: ').appendint(angle).toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingLeft(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' Building Left').toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;
    

procedure TRTSLayer2SelectedLogHelper.buildingRight(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(' Building Right').toString(), TJava.Box(Self), Self.BUILDING_CHASE);
    finally
        abT1.Free;
    end;
end;

function abConstructTRTSLayer2SelectedLogHelper: TObject;
begin
  Result := TRTSLayer2SelectedLogHelper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSLayer2SelectedLogHelper, 'org.allbinary.game.layer.RTSLayer2SelectedLogHelper', @abConstructTRTSLayer2SelectedLogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRTSLayer2SelectedLogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.RTSLayer2SelectedLogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

