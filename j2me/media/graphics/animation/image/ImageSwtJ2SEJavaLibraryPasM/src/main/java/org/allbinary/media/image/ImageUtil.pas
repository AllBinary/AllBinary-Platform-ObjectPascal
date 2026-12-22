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
// package org.allbinary.media.image
unit ImageUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, SwtWidgetsCanvas, Composite, LogUtil, CommonSeps, CommonStrings, SwtEventsPaintEvent, PaintListener, SwtGraphicsImage;

type
  {AB:TYPES}
  TImageUtil = class; {AB:FORWARD}
  TImageUtil_Anon_drawTransformedImage_1 = class; {AB:FORWARD}
  TImageUtil_Anon_drawTransformedImage_1 = class(TInterfacedObject, IPaintListener)
  public
    dx: Integer;
    dy: Integer;
    image: TSwtGraphicsImage;
    width: Integer;
    height: Integer;
    procedure InitFields;
    function JavaObject: TObject;
        constructor Create(dx: Integer; dy: Integer; image: TSwtGraphicsImage; width: Integer; height: Integer);
        procedure paintControl(event: TSwtEventsPaintEvent); virtual;
  end;
  TImageUtil = class(TObject)
  public
    logUtil: TLogUtil;
    commonStrings: TCommonStrings;
    commonSeps: TCommonSeps;
    IIOIMAGE_POOL_NAME: string;
    CREATE_BUFFERED_IMAGE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TImageUtil;
    class function abRead_instance: TImageUtil; static;
    class property instance: TImageUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TImageUtil; static;
        constructor Create;
        function create_(width: Integer; height: Integer): TSwtGraphicsImage; virtual;
        function createBufferedImage(bufferedImageArray: TArray<TSwtGraphicsImage>; percent: Integer; scale: Boolean): TArray<TSwtGraphicsImage>; virtual;
        function createBufferedImage2(bufferedImageArray: TArray<TSwtGraphicsImage>; percent: Single; scale: Boolean): TArray<TSwtGraphicsImage>; virtual;
        function createBufferedImage3(bufferedImageArray: TArray<TSwtGraphicsImage>; width: Integer; height: Integer; scale: Boolean): TArray<TSwtGraphicsImage>; virtual;
        function createBufferedImage4(bufferedImage: TSwtGraphicsImage; newWidth: Integer; newHeight: Integer): TSwtGraphicsImage; virtual;
        function createBufferedImage5(bufferedImage: TSwtGraphicsImage; newWidth: Integer; newHeight: Integer; scale: Boolean): TSwtGraphicsImage; virtual;
        function createBufferedImage6(bufferedImage: TSwtGraphicsImage; newWidth: Integer; newHeight: Integer; scale: Boolean; allowTranslate: Boolean): TSwtGraphicsImage; virtual;
        function drawTransformedImage(image: TSwtGraphicsImage; parent: TComposite; dx: Integer; dy: Integer; width: Integer; height: Integer): TSwtWidgetsCanvas; virtual;
        function toString(bufferedImage: TSwtGraphicsImage): string; virtual;
  end;

implementation
uses
  SWT, GC, ImageData, StringMaker, CommonLabels, Transform, SwtDisplay, BareMain, SwtGraphicsRectangle;


{AB:CODE}

procedure TImageUtil_Anon_drawTransformedImage_1.InitFields;
begin
  
  
  
  
  
end;

function TImageUtil_Anon_drawTransformedImage_1.JavaObject: TObject;
begin
  Result := Self;
end;
    

    constructor TImageUtil_Anon_drawTransformedImage_1.Create(dx: Integer; dy: Integer; image: TSwtGraphicsImage; width: Integer; height: Integer);
begin
            inherited Create();
            InitFields;
            Self.dx := dx;
            Self.dy := dy;
            Self.image := image;
            Self.width := width;
            Self.height := height;
end;
    

    procedure TImageUtil_Anon_drawTransformedImage_1.paintControl(event: TSwtEventsPaintEvent);
var
  gc_: TGC;
  affineTransform: TTransform;
  abT1: TSwtGraphicsRectangle;
  abT2: TSwtGraphicsRectangle;
begin
            abT1 := nil;
            abT2 := nil;
        try
            gc_ := event.gc;
            affineTransform := TTransform.Create(gc_.getDevice());
            affineTransform.translate(Self.dx, Self.dy);
            gc_.setAntialias(TSWT.ON_);
            gc_.setInterpolation(TSWT.HIGH);
            gc_.drawImage(Self.image, 0, 0, TJava.Assign<TSwtGraphicsRectangle>(abT1, Self.image.getBounds()).width, TJava.Assign<TSwtGraphicsRectangle>(abT2, Self.image.getBounds()).height, 0, 0, Self.width, Self.height);
        finally
            abT1.Free;
            abT2.Free;
        end;
end;

procedure TImageUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonStrings := TCommonStrings.getInstance();
  Self.commonSeps := TCommonSeps.getInstance();
  Self.IIOIMAGE_POOL_NAME := 'IIOIMAGE_POOL_NAME';
  Self.CREATE_BUFFERED_IMAGE := 'createBufferedImage';
end;
class procedure TImageUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TImageUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TImageUtil.abRead_instance: TImageUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TImageUtil.getInstance: TImageUtil;
begin
        Exit(TImageUtil.instance);
end;
    

constructor TImageUtil.Create;
begin
    inherited Create;
    InitFields;
        try
            Self.logUtil.putF(Self.commonStrings.START, TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_);
        except
            on e: SysUtils.Exception do begin
            Self.logUtil.put(Self.commonStrings.EXCEPTION, TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_, TJava.Box(e));
            end;
        end;
end;
    

function TImageUtil.create_(width: Integer; height: Integer): TSwtGraphicsImage;
var
  display: TSwtDisplay;
begin
        display := TBareMain.shell.getDisplay();
        Exit(TSwtGraphicsImage.Create(display, width, height));
end;
    

// throws Exception
function TImageUtil.createBufferedImage(bufferedImageArray: TArray<TSwtGraphicsImage>; percent: Integer; scale: Boolean): TArray<TSwtGraphicsImage>;
var
  size: Integer;
  scaledBufferedImageArray: TArray<TSwtGraphicsImage>;
  bufferedImage: TSwtGraphicsImage;
  imageData_: TImageData;
  newWidth: Integer;
  newHeight: Integer;
  index: Integer;
begin
        size := System.Length(bufferedImageArray);
        scaledBufferedImageArray := TJava.NewArray<TSwtGraphicsImage>(size);
        
        
        for index := 0 to size - 1 do begin
            bufferedImage := bufferedImageArray[index];
            imageData_ := bufferedImage.getImageData();
            newWidth := Integer(TJava.ToIntegral((TJava.Divide((imageData_.width) * (percent), 100))));
            newHeight := Integer(TJava.ToIntegral((TJava.Divide((imageData_.height) * (percent), 100))));
            scaledBufferedImageArray[index] := Self.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        end;
        Exit(scaledBufferedImageArray);
end;
    

// throws Exception
function TImageUtil.createBufferedImage2(bufferedImageArray: TArray<TSwtGraphicsImage>; percent: Single; scale: Boolean): TArray<TSwtGraphicsImage>;
var
  size: Integer;
  scaledBufferedImageArray: TArray<TSwtGraphicsImage>;
  bufferedImage: TSwtGraphicsImage;
  imageData_: TImageData;
  newWidth: Integer;
  newHeight: Integer;
  index: Integer;
begin
        size := System.Length(bufferedImageArray);
        scaledBufferedImageArray := TJava.NewArray<TSwtGraphicsImage>(size);
        
        
        for index := 0 to size - 1 do begin
            bufferedImage := bufferedImageArray[index];
            imageData_ := bufferedImage.getImageData();
            newWidth := Integer(TJava.ToIntegral(((imageData_.width) * (percent))));
            newHeight := Integer(TJava.ToIntegral(((imageData_.height) * (percent))));
            scaledBufferedImageArray[index] := Self.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        end;
        Exit(scaledBufferedImageArray);
end;
    

// throws Exception
function TImageUtil.createBufferedImage3(bufferedImageArray: TArray<TSwtGraphicsImage>; width: Integer; height: Integer; scale: Boolean): TArray<TSwtGraphicsImage>;
var
  size: Integer;
  scaledBufferedImageArray: TArray<TSwtGraphicsImage>;
  index: Integer;
begin
        size := System.Length(bufferedImageArray);
        scaledBufferedImageArray := TJava.NewArray<TSwtGraphicsImage>(size);
        for index := 0 to size - 1 do begin
            scaledBufferedImageArray[index] := Self.createBufferedImage5(bufferedImageArray[index], width, height, scale);
        end;
        Exit(scaledBufferedImageArray);
end;
    

// throws Exception
function TImageUtil.createBufferedImage4(bufferedImage: TSwtGraphicsImage; newWidth: Integer; newHeight: Integer): TSwtGraphicsImage;
begin
        Exit(Self.createBufferedImage5(bufferedImage, newWidth, newHeight, True));
end;
    

// throws Exception
function TImageUtil.createBufferedImage5(bufferedImage: TSwtGraphicsImage; newWidth: Integer; newHeight: Integer; scale: Boolean): TSwtGraphicsImage;
begin
        Exit(Self.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, False));
end;
    

// throws Exception
function TImageUtil.createBufferedImage6(bufferedImage: TSwtGraphicsImage; newWidth: Integer; newHeight: Integer; scale: Boolean; allowTranslate: Boolean): TSwtGraphicsImage;
var
  imageData_: TImageData;
  width: Single;
  height: Single;
  d_newWidth: Single;
  d_newHeight: Single;
  widthRatio: Single;
  heightRatio: Single;
  ratioX: Single;
  ratioY: Single;
  dx: Single;
  dy: Single;
  newBufferedImage: TSwtGraphicsImage;
  gc_: TGC;
  affineTransform: TTransform;
  abT3: TStringMaker;
  abT4: TStringMaker;
  abT1: TSwtGraphicsRectangle;
  abT2: TSwtGraphicsRectangle;
begin
        abT3 := nil;
        abT4 := nil;
        abT1 := nil;
        abT2 := nil;
    try
        imageData_ := bufferedImage.getImageData();
        width := imageData_.width;
        height := imageData_.height;
        d_newWidth := newWidth;
        d_newHeight := newHeight;
        widthRatio := (d_newWidth) / (width);
        heightRatio := (d_newHeight) / (height);
        ratioX := 1.0;
        ratioY := 1.0;
        if scale then begin
            ratioX := widthRatio;
            ratioY := heightRatio;
        end;
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT3, TStringMaker.Create()).appendfloat(width).append(Self.commonSeps.FORWARD_SLASH).appendfloat(height).append(Self.commonSeps.COLON).appendint(newWidth).append(Self.commonSeps.FORWARD_SLASH).appendint(newHeight).append(Self.commonSeps.COLON).appendfloat(widthRatio).append(Self.commonSeps.FORWARD_SLASH).appendfloat(heightRatio).toString(), TJava.Box(Self), Self.CREATE_BUFFERED_IMAGE);
        dx := 0.0;
        dy := 0.0;
        if (not (scale)) and (allowTranslate) then begin
            dx := (((newWidth) - (width))) / (2.0);
            dy := (((newHeight) - (height))) / (2.0);
            Self.logUtil.putF(TJava.Assign<TStringMaker>(abT4, TStringMaker.Create()).append('Translate dx: ').appendfloat(dx).append(' dy: ').appendfloat(dy).toString(), TJava.Box(Self), Self.CREATE_BUFFERED_IMAGE);
        end;
        newBufferedImage := TSwtGraphicsImage.Create(TBareMain.shell.getDisplay(), newWidth, newHeight);
        gc_ := TGC.Create(newBufferedImage, 0);
        affineTransform := TTransform.Create(gc_.getDevice());
        affineTransform.scale(ratioX, ratioY);
        affineTransform.translate(dx, dy);
        gc_.setTransform(affineTransform);
        gc_.setAntialias(TSWT.ON_);
        gc_.setInterpolation(TSWT.HIGH);
        gc_.drawImage(bufferedImage, 0, 0, TJava.Assign<TSwtGraphicsRectangle>(abT1, bufferedImage.getBounds()).width, TJava.Assign<TSwtGraphicsRectangle>(abT2, bufferedImage.getBounds()).height, 0, 0, newWidth, newHeight);
        gc_.dispose_();
        Exit(newBufferedImage);
    finally
        abT3.Free;
        abT4.Free;
        abT1.Free;
        abT2.Free;
    end;
end;
    

function TImageUtil.drawTransformedImage(image: TSwtGraphicsImage; parent: TComposite; dx: Integer; dy: Integer; width: Integer; height: Integer): TSwtWidgetsCanvas;
var
  imageCanvas: TSwtWidgetsCanvas;
begin
        imageCanvas := TSwtWidgetsCanvas.Create(parent, TSWT.NONE_);
        imageCanvas.addPaintListener(TImageUtil_Anon_drawTransformedImage_1.Create(dx, dy, image, width, height));
        Exit(imageCanvas);
end;
    

function TImageUtil.toString(bufferedImage: TSwtGraphicsImage): string;
var
  commonLabels_: TCommonLabels;
  stringBuffer: TStringMaker;
  imageData_: TImageData;
begin
        stringBuffer := nil;
    try
        commonLabels_ := TCommonLabels.getInstance();
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        imageData_ := bufferedImage.getImageData();
        stringBuffer.append(' org.eclipse.swt.graphics.Image: ');
        stringBuffer.append(commonLabels_.WIDTH_LABEL);
        stringBuffer.appendint(Integer(TJava.ToIntegral(imageData_.width)));
        stringBuffer.append(commonLabels_.HEIGHT_LABEL);
        stringBuffer.appendint(Integer(TJava.ToIntegral(imageData_.height)));
        stringBuffer.append(' Type: ');
        stringBuffer.appendint(Integer(TJava.ToIntegral(imageData_.type_)));
        Exit(stringBuffer.toString());
    finally
        stringBuffer.Free;
    end;
end;

function abConstructTImageUtil: TObject;
begin
  Result := TImageUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageUtil, 'org.allbinary.media.image.ImageUtil', @abConstructTImageUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TImageUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.image.ImageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

