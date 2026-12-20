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
// package org.allbinary.game.displayable.canvas
unit MyFormUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, Rectangle, LogUtil, CommonStrings;

type
  {AB:TYPES}
  TMyFormUtil = class(TObject)
  public
    logUtil: TLogUtil;
    commonStrings: TCommonStrings;
    popupMenuRectangle: TRectangle;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMyFormUtil;
    class function abRead_instance: TMyFormUtil; static;
    class property instance: TMyFormUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TMyFormUtil; static;
        procedure updateMeasurement(graphics_: TGraphics); virtual;
        function getPopupMenuRectangle: TRectangle; virtual;
  end;

implementation
uses
  Font, Features, PointFactory, RectangleFactory, DisplayInfoSingleton, MyFontProcessor, OpenGLFeatureFactory, SWTJOGLProcessor;


{AB:CODE}

procedure TMyFormUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonStrings := TCommonStrings.getInstance();
  Self.popupMenuRectangle := TRectangleFactory.SINGLETON;
end;
class procedure TMyFormUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMyFormUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMyFormUtil.abRead_instance: TMyFormUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TMyFormUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TMyFormUtil.getInstance: TMyFormUtil;
begin
        Exit(TMyFormUtil.instance);
end;
    

procedure TMyFormUtil.updateMeasurement(graphics_: TGraphics);
var
  font_: TFont;
  displayInfo: TDisplayInfoSingleton;
  features_: TFeatures;
  isOpenGL: Boolean;
  TOTAL_CHAR_WIDTH: Integer;
  width: Integer;
  pointFactory_: TPointFactory;
begin
        font_ := graphics_.getFont();
        displayInfo := TDisplayInfoSingleton.getInstance();
        features_ := TFeatures.getInstance();
        isOpenGL := features_.isDefault(TOpenGLFeatureFactory.getInstance().OPENGL);
        TOTAL_CHAR_WIDTH := TJava.IfThen<System.Variant>((TSWTJOGLProcessor.getInstance().isJOGL()) and (isOpenGL), 2, 3);
        width := TMyFontProcessor.defaultStringWidth(font_, TOTAL_CHAR_WIDTH);
        pointFactory_ := TPointFactory.getInstance();
        if (displayInfo.getLastHeight()) < (320) then begin
            Self.popupMenuRectangle := TRectangle.Create(pointFactory_.createXY(0, 25), width, (((font_.getHeight()) * (4))) + (2));
        end else begin
            Self.popupMenuRectangle := TRectangle.Create(pointFactory_.createXY(0, (displayInfo.getLastHalfHeight()) - (70)), width, ((font_.getHeight()) * (5)));
        end;
end;
    

function TMyFormUtil.getPopupMenuRectangle: TRectangle;
begin
        Exit(Self.popupMenuRectangle);
end;

function abConstructTMyFormUtil: TObject;
begin
  Result := TMyFormUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMyFormUtil, 'org.allbinary.game.displayable.canvas.MyFormUtil', @abConstructTMyFormUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMyFormUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.MyFormUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

