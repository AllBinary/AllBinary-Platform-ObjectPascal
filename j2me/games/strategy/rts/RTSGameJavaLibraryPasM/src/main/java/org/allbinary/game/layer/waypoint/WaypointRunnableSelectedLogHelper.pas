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
// package org.allbinary.game.layer.waypoint
unit WaypointRunnableSelectedLogHelper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PathFindingLayerInterface, LogUtil, CommonStrings, WaypointRunnableLogHelper;

type
  {AB:TYPES}
  TWaypointRunnableSelectedLogHelper = class(TWaypointRunnableLogHelper)
  public
    logUtil: TLogUtil;
    commonStrings: TCommonStrings;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TWaypointRunnableSelectedLogHelper;
    class function abRead_instanceC: TWaypointRunnableSelectedLogHelper; static;
    class property instanceC: TWaypointRunnableSelectedLogHelper read abRead_instanceC;
    procedure InitFields;
    constructor Create;
        class function getInstance: TWaypointRunnableSelectedLogHelper; static;
        procedure start(pathFindingLayerInterface_: IPathFindingLayerInterface); override;
        procedure end_(pathFindingLayerInterface_: IPathFindingLayerInterface); override;
  end;

implementation
uses
  StringMaker;


{AB:CODE}

procedure TWaypointRunnableSelectedLogHelper.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonStrings := TCommonStrings.getInstance();
end;
class procedure TWaypointRunnableSelectedLogHelper.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TWaypointRunnableSelectedLogHelper.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TWaypointRunnableSelectedLogHelper.abRead_instanceC: TWaypointRunnableSelectedLogHelper;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TWaypointRunnableSelectedLogHelper.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TWaypointRunnableSelectedLogHelper.getInstance: TWaypointRunnableSelectedLogHelper;
begin
        Exit(TWaypointRunnableSelectedLogHelper.instanceC);
end;
    

procedure TWaypointRunnableSelectedLogHelper.start(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(Self.commonStrings.START_RUNNABLE).toString(), TJava.Box(Self), Self.commonStrings.RUN);
    finally
        abT1.Free;
    end;
end;
    

procedure TWaypointRunnableSelectedLogHelper.end_(pathFindingLayerInterface_: IPathFindingLayerInterface);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(pathFindingLayerInterface_.getName()).append(Self.commonStrings.END_RUNNABLE).toString(), TJava.Box(Self), Self.commonStrings.RUN);
    finally
        abT1.Free;
    end;
end;

function abConstructTWaypointRunnableSelectedLogHelper: TObject;
begin
  Result := TWaypointRunnableSelectedLogHelper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TWaypointRunnableSelectedLogHelper, 'org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper', @abConstructTWaypointRunnableSelectedLogHelper);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TWaypointRunnableSelectedLogHelper.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

