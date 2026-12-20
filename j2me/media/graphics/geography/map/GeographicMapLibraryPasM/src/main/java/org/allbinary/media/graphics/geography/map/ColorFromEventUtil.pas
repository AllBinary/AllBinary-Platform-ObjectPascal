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
// package org.allbinary.media.graphics.geography.map
unit ColorFromEventUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryGameCanvas, BasicColor;

type
  {AB:TYPES}
  TColorFromEventUtil = class(TObject)
  public
    YELLOW: TBasicColor;
    COLOR_INT: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TColorFromEventUtil;
    class function abRead_instance: TColorFromEventUtil; static;
    class property instance: TColorFromEventUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TColorFromEventUtil; static;
        function getForegroundColor(gameCanvasInterface: TAllBinaryGameCanvas): TBasicColor; virtual;
  end;

implementation
uses
  GeographicMapCompositeInterface, BasicGeographicMap, BasicColorFactory;


{AB:CODE}

procedure TColorFromEventUtil.InitFields;
begin
  Self.YELLOW := TBasicColorFactory.getInstance().YELLOW;
  Self.COLOR_INT := Self.YELLOW.intValue();
end;
class procedure TColorFromEventUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TColorFromEventUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TColorFromEventUtil.abRead_instance: TColorFromEventUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TColorFromEventUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TColorFromEventUtil.getInstance: TColorFromEventUtil;
begin
        Exit(TColorFromEventUtil.instance);
end;
    

function TColorFromEventUtil.getForegroundColor(gameCanvasInterface: TAllBinaryGameCanvas): TBasicColor;
var
  color: TBasicColor;
  geographicMapCompositeInterface_: IGeographicMapCompositeInterface;
  geographicMapInterface: TBasicGeographicMap;
  foregroundBasicColor: TBasicColor;
begin
        color := Self.YELLOW;
        geographicMapCompositeInterface_ := (TJava.ToObject(gameCanvasInterface.getLayerManager()) as IGeographicMapCompositeInterface);
        geographicMapInterface := geographicMapCompositeInterface_.getGeographicMapInterface()[0];
        if (geographicMapInterface) <> (nil) then begin
            foregroundBasicColor := geographicMapInterface.getForegroundBasicColor();
            color := foregroundBasicColor;
        end;
        Exit(color);
end;

function abConstructTColorFromEventUtil: TObject;
begin
  Result := TColorFromEventUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TColorFromEventUtil, 'org.allbinary.media.graphics.geography.map.ColorFromEventUtil', @abConstructTColorFromEventUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TColorFromEventUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.ColorFromEventUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

