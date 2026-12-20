{
 
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit AdvancedRTSLayerUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BaseRaceTrackGeographicMap, ABHashtable;

type
  {AB:TYPES}
  TAdvancedRTSLayerUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAdvancedRTSLayerUtil;
    class function abRead_instance: TAdvancedRTSLayerUtil; static;
    class property instance: TAdvancedRTSLayerUtil read abRead_instance;
    constructor Create;
        class function getInstance: TAdvancedRTSLayerUtil; static;
        function createFakeRTSLayerHashtable(baseRaceTrackGeographicMap_: TBaseRaceTrackGeographicMap): TABHashtable<TObject, TObject>;
  end;

implementation
uses
  RTSLayerUtil, WorkWaypoint, SmallIntegerSingletonFactory;


{AB:CODE}
class procedure TAdvancedRTSLayerUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAdvancedRTSLayerUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAdvancedRTSLayerUtil.abRead_instance: TAdvancedRTSLayerUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAdvancedRTSLayerUtil.Create;
begin
  inherited Create;
end;
    

class function TAdvancedRTSLayerUtil.getInstance: TAdvancedRTSLayerUtil;
begin
        Exit(TAdvancedRTSLayerUtil.instance);
end;
    

function TAdvancedRTSLayerUtil.createFakeRTSLayerHashtable(baseRaceTrackGeographicMap_: TBaseRaceTrackGeographicMap): TABHashtable<TObject, TObject>;
var
  hashtable: TABHashtable<TObject, TObject>;
begin
        hashtable := TRTSLayerUtil.getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap_);
        hashtable.put(TJava.Box(TWorkWaypoint.ID), TJava.Box(TSmallIntegerSingletonFactory.getInstance().getAt(50)));
        Exit(hashtable);
end;

function abConstructTAdvancedRTSLayerUtil: TObject;
begin
  Result := TAdvancedRTSLayerUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAdvancedRTSLayerUtil, 'org.allbinary.game.layer.AdvancedRTSLayerUtil', @abConstructTAdvancedRTSLayerUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAdvancedRTSLayerUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.AdvancedRTSLayerUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

