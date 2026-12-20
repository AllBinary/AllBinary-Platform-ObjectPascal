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
// package org.allbinary.graphics.displayable
unit CanvasStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList;

type
  {AB:TYPES}
  TCanvasStrings = class(TObject)
  public
    CONSTRUCTOR_: string;
    PAUSE: string;
    UN_PAUSE: string;
    SET_FULL_SCREEN_MODE: string;
    SIZE_CHANGED: string;
    SCALED_IMAGES: string;
    PAINT: string;
    ON_DISPLAY_CHANGE_EVENT: string;
    UPDATE_MEASUREMENT: string;
    FD_WIDTH: string;
    FD_HEIGHT: string;
    EMPTY_CHILD_NAME_LIST: TBasicArrayList;
    ABOUT: string;
    OPTIONS: string;
    FONT_ATLAS: string;
    OBJ_MODEL: string;
    MD2_MODEL: string;
    _PNG: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCanvasStrings;
    class function abRead_instance: TCanvasStrings; static;
    class property instance: TCanvasStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCanvasStrings; static;
  end;

implementation
uses
  BasicArrayListUtil;


{AB:CODE}

procedure TCanvasStrings.InitFields;
begin
  Self.CONSTRUCTOR_ := 'MyCanvas::MyCanvas';
  Self.PAUSE := 'MyCanvas::pause';
  Self.UN_PAUSE := 'MyCanvas::unPause';
  Self.SET_FULL_SCREEN_MODE := 'setFullScreenMode';
  Self.SIZE_CHANGED := 'sizeChanged';
  Self.SCALED_IMAGES := 'scaledImages';
  Self.PAINT := 'paint';
  Self.ON_DISPLAY_CHANGE_EVENT := 'onDisplayChangeEvent';
  Self.UPDATE_MEASUREMENT := 'updateMeasurement';
  Self.FD_WIDTH := ' font/display width: ';
  Self.FD_HEIGHT := ' font/display height: ';
  Self.EMPTY_CHILD_NAME_LIST := TBasicArrayListUtil.getInstance().getImmutableInstance();
  Self.ABOUT := 'About';
  Self.OPTIONS := 'Options';
  Self.FONT_ATLAS := '/font.png';
  Self.OBJ_MODEL := '_obj';
  Self.MD2_MODEL := '_md2';
  Self._PNG := '.png';
end;
class procedure TCanvasStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCanvasStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCanvasStrings.abRead_instance: TCanvasStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCanvasStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCanvasStrings.getInstance: TCanvasStrings;
begin
        Exit(TCanvasStrings.instance);
end;

function abConstructTCanvasStrings: TObject;
begin
  Result := TCanvasStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCanvasStrings, 'org.allbinary.graphics.displayable.CanvasStrings', @abConstructTCanvasStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCanvasStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.CanvasStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

