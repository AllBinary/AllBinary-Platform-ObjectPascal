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
// package org.allbinary.game.canvas
unit ABToGBUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Canvas, AllBinaryGameLayerManager;

type
  {AB:TYPES}
  TABToGBUtil = class(TObject)
  public
    abCanvas: TCanvas;
    allBinaryGameLayerManager: TAllBinaryGameLayerManager;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TABToGBUtil;
    class function abRead_instance: TABToGBUtil; static;
    class property instance: TABToGBUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TABToGBUtil; static;
  end;

implementation
uses
  NullCanvas;


{AB:CODE}

procedure TABToGBUtil.InitFields;
begin
  Self.abCanvas := TNullCanvas.NULL_CANVAS;
  Self.allBinaryGameLayerManager := TAllBinaryGameLayerManager.getNullInstance();
end;
class procedure TABToGBUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TABToGBUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TABToGBUtil.abRead_instance: TABToGBUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TABToGBUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TABToGBUtil.getInstance: TABToGBUtil;
begin
        Exit(TABToGBUtil.instance);
end;

function abConstructTABToGBUtil: TObject;
begin
  Result := TABToGBUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TABToGBUtil, 'org.allbinary.game.canvas.ABToGBUtil', @abConstructTABToGBUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TABToGBUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.canvas.ABToGBUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

