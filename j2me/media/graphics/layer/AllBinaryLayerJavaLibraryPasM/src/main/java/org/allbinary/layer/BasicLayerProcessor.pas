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
// package org.allbinary.layer
unit BasicLayerProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, BasicArrayList, AllBinaryLayer, AllBinaryLayerManager;

type
  {AB:TYPES}
  TBasicLayerProcessor = class(TObject)
  public
    logUtil: TLogUtil;
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_LAYER_PROCESSOR: TBasicLayerProcessor;
    class function abRead_NULL_LAYER_PROCESSOR: TBasicLayerProcessor; static;
    class property NULL_LAYER_PROCESSOR: TBasicLayerProcessor read abRead_NULL_LAYER_PROCESSOR;
    procedure InitFields;
        constructor Create;
        procedure add(layerInterface: TAllBinaryLayer); virtual;
        procedure process(allBinaryLayerManager_: TAllBinaryLayerManager); virtual;
        function getList: TBasicArrayList; virtual;
  end;

implementation
uses
  CommonStrings, BasicArrayListD;


{AB:CODE}

procedure TBasicLayerProcessor.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.list := TBasicArrayListD.Create();
end;
class procedure TBasicLayerProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_LAYER_PROCESSOR := TBasicLayerProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicLayerProcessor.abRead_NULL_LAYER_PROCESSOR: TBasicLayerProcessor;
begin
  abInitStatics();
  Result := abValue_NULL_LAYER_PROCESSOR;
end;

    

constructor TBasicLayerProcessor.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TBasicLayerProcessor.add(layerInterface: TAllBinaryLayer);
begin
        if not (Self.list.contains(TJava.Box(layerInterface))) then begin
            Self.list.add(TJava.Box(layerInterface));
        end;
end;
    

// throws Exception
procedure TBasicLayerProcessor.process(allBinaryLayerManager_: TAllBinaryLayerManager);
begin
        raise SysUtils.Exception.Create(TCommonStrings.getInstance().NOT_IMPLEMENTED);
end;
    

function TBasicLayerProcessor.getList: TBasicArrayList;
begin
        Exit(Self.list);
end;

function abConstructTBasicLayerProcessor: TObject;
begin
  Result := TBasicLayerProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicLayerProcessor, 'org.allbinary.layer.BasicLayerProcessor', @abConstructTBasicLayerProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicLayerProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.layer.BasicLayerProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

