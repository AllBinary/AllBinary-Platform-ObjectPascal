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
// package org.allbinary.game.layer.drop
unit DropLayerProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayerManager, BasicLayerProcessor;

type
  {AB:TYPES}
  TDropLayerProcessor = class(TBasicLayerProcessor)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_LAYER_PROCESSOR: TBasicLayerProcessor;
    class function abRead_LAYER_PROCESSOR: TBasicLayerProcessor; static;
    class property LAYER_PROCESSOR: TBasicLayerProcessor read abRead_LAYER_PROCESSOR;
        constructor Create;
        class function getInstance: TBasicLayerProcessor; static;
        procedure process(allBinaryLayerManager_: TAllBinaryLayerManager); override;
  end;

implementation
uses
  DropLayerInterface, AllBinaryLayer, BasicArrayList;


{AB:CODE}
class procedure TDropLayerProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_LAYER_PROCESSOR := TDropLayerProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDropLayerProcessor.abRead_LAYER_PROCESSOR: TBasicLayerProcessor;
begin
  abInitStatics();
  Result := abValue_LAYER_PROCESSOR;
end;

    

constructor TDropLayerProcessor.Create;
begin
    inherited Create;
end;
    

class function TDropLayerProcessor.getInstance: TBasicLayerProcessor;
begin
        Exit(TDropLayerProcessor.LAYER_PROCESSOR);
end;
    

// throws Exception
procedure TDropLayerProcessor.process(allBinaryLayerManager_: TAllBinaryLayerManager);
var
  list: TBasicArrayList;
  size: Integer;
  layerInterface: TAllBinaryLayer;
  dropLayerInterface_: IDropLayerInterface;
  index: Integer;
begin
        list := Self.getList();
        size := list.size();
        
        
        for index := 0 to size - 1 do begin
            layerInterface := TAllBinaryLayer(TJava.ToObject(list.objectArray[index]));
            dropLayerInterface_ := (TJava.ToObject(layerInterface) as IDropLayerInterface);
            layerInterface := TAllBinaryLayer(TJava.ToObject(dropLayerInterface_.getDroppedLayer()));
            allBinaryLayerManager_.append(layerInterface);
        end;
        list.clear();
end;

function abConstructTDropLayerProcessor: TObject;
begin
  Result := TDropLayerProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDropLayerProcessor, 'org.allbinary.game.layer.drop.DropLayerProcessor', @abConstructTDropLayerProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDropLayerProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.drop.DropLayerProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

