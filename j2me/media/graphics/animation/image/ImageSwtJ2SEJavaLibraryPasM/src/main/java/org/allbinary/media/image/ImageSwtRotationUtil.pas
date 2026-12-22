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
unit ImageSwtRotationUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Features, GameFeatureFactory, LogUtil, CommonStrings, GC, SwtGraphicsImage, ImageUtil;

type
  {AB:TYPES}
  TImageSwtRotationUtil = class(TObject)
  public
    logUtil: TLogUtil;
    commonStrings: TCommonStrings;
    imageUtil: TImageUtil;
    gameFeatureFactory: TGameFeatureFactory;
    features: TFeatures;
    NO_COPY: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TImageSwtRotationUtil;
    class function abRead_instance: TImageSwtRotationUtil; static;
    class property instance: TImageSwtRotationUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TImageSwtRotationUtil; static;
        constructor Create;
        function getRotatedImage(bufferedImage: TSwtGraphicsImage; totalAngle: Integer): TSwtGraphicsImage; virtual;
        function getRotatedImage2(bufferedImage: TSwtGraphicsImage; newBufferedImage: TSwtGraphicsImage; gc_: TGC; angle: Single): TSwtGraphicsImage;
        function rotateImage(originalSwtImage: TSwtGraphicsImage; newSwtImage: TSwtGraphicsImage; gc_: TGC; totalAngle: Integer): TSwtGraphicsImage; virtual;
        function getRotatedImageSWT(bufferedImage: TSwtGraphicsImage; newSwtImage: TSwtGraphicsImage; gc_: TGC; totalAngle: Integer): TSwtGraphicsImage; virtual;
        function getRotatedImages(bufferedImage: TSwtGraphicsImage; numberOfFrames: Integer; totalAngle: Integer): TArray<TSwtGraphicsImage>; virtual;
        function createSpriteImage(bufferedImageArray: TArray<TSwtGraphicsImage>): TSwtGraphicsImage; virtual;
  end;

implementation
uses
  SWT, ImageData, SwtGraphicsRectangle;


{AB:CODE}

procedure TImageSwtRotationUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonStrings := TCommonStrings.getInstance();
  Self.imageUtil := TImageUtil.getInstance();
  Self.gameFeatureFactory := TGameFeatureFactory.getInstance();
  Self.features := TFeatures.getInstance();
  Self.NO_COPY := 'SWT should not copy images after initial loading as the alpha is not honored';
end;
class procedure TImageSwtRotationUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TImageSwtRotationUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TImageSwtRotationUtil.abRead_instance: TImageSwtRotationUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TImageSwtRotationUtil.getInstance: TImageSwtRotationUtil;
begin
        Exit(TImageSwtRotationUtil.instance);
end;
    

constructor TImageSwtRotationUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TImageSwtRotationUtil.getRotatedImage(bufferedImage: TSwtGraphicsImage; totalAngle: Integer): TSwtGraphicsImage;
begin
        if not (Self.features.isFeature(Self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) then begin
            Self.logUtil.putF(Self.NO_COPY, TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_);
            Exit(bufferedImage);
        end;
        Exit(bufferedImage);
end;
    

function TImageSwtRotationUtil.getRotatedImage2(bufferedImage: TSwtGraphicsImage; newBufferedImage: TSwtGraphicsImage; gc_: TGC; angle: Single): TSwtGraphicsImage;
begin
        if not (Self.features.isFeature(Self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) then begin
            Self.logUtil.putF(Self.NO_COPY, TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_);
            Exit(bufferedImage);
        end;
        Exit(bufferedImage);
end;
    

function TImageSwtRotationUtil.rotateImage(originalSwtImage: TSwtGraphicsImage; newSwtImage: TSwtGraphicsImage; gc_: TGC; totalAngle: Integer): TSwtGraphicsImage;
begin
        Exit(Self.getRotatedImage2(originalSwtImage, newSwtImage, gc_, totalAngle));
end;
    

function TImageSwtRotationUtil.getRotatedImageSWT(bufferedImage: TSwtGraphicsImage; newSwtImage: TSwtGraphicsImage; gc_: TGC; totalAngle: Integer): TSwtGraphicsImage;
begin
        Exit(Self.getRotatedImage2(bufferedImage, newSwtImage, gc_, totalAngle));
end;
    

function TImageSwtRotationUtil.getRotatedImages(bufferedImage: TSwtGraphicsImage; numberOfFrames: Integer; totalAngle: Integer): TArray<TSwtGraphicsImage>;
var
  bufferedImageArray: TArray<TSwtGraphicsImage>;
  angle: Integer;
  size: Integer;
  index: Integer;
begin
        bufferedImageArray := TJava.NewArray<TSwtGraphicsImage>(numberOfFrames);
        
        size := System.Length(bufferedImageArray);
        for index := 0 to size - 1 do begin
            angle := (((totalAngle) div (size))) * (index);
            bufferedImageArray[index] := Self.getRotatedImage(bufferedImage, angle);
        end;
        Exit(bufferedImageArray);
end;
    

function TImageSwtRotationUtil.createSpriteImage(bufferedImageArray: TArray<TSwtGraphicsImage>): TSwtGraphicsImage;
var
  columns: Integer;
  rows: Integer;
  size: Integer;
  firstBufferedImage: TSwtGraphicsImage;
  imageData_: TImageData;
  bufferedImage: TSwtGraphicsImage;
  gc_: TGC;
  columnIndex: Integer;
  rowIndex: Integer;
  nextBufferedImage: TSwtGraphicsImage;
  index: Integer;
  abT1: TSwtGraphicsRectangle;
  abT2: TSwtGraphicsRectangle;
begin
        abT1 := nil;
        abT2 := nil;
    try
        columns := 9;
        rows := 0;
        size := System.Length(bufferedImageArray);
        if (size) < (columns) then begin
            columns := size;
        end;
        rows := ((size) div (columns));
        if ((size) mod (columns)) <> (0) then begin
            Inc(rows);
        end;
        firstBufferedImage := bufferedImageArray[0];
        imageData_ := firstBufferedImage.getImageData();
        bufferedImage := Self.imageUtil.create_((imageData_.width) * (columns), (imageData_.height) * (rows));
        gc_ := TGC.Create(bufferedImage, 0);
        gc_.setAntialias(TSWT.ON_);
        gc_.setInterpolation(TSWT.HIGH);
        columnIndex := 0;
        rowIndex := 0;
        
        for index := 0 to size - 1 do begin
            if (((index) div (9)) <> (0)) and (((index) mod (9)) = (0)) then begin
                Inc(rowIndex);
                columnIndex := 0;
            end;
            nextBufferedImage := bufferedImageArray[index];
            imageData_ := nextBufferedImage.getImageData();
            gc_.drawImage(bufferedImage, 0, 0, TJava.AssignFree<TSwtGraphicsRectangle>(abT1, bufferedImage.getBounds()).width, TJava.AssignFree<TSwtGraphicsRectangle>(abT2, bufferedImage.getBounds()).height, (imageData_.width) * (columnIndex), (imageData_.height) * (rowIndex), imageData_.width, imageData_.height);
            Inc(columnIndex);
        end;
        gc_.dispose_();
        Exit(bufferedImage);
    finally
        abT1.Free;
        abT2.Free;
    end;
end;

function abConstructTImageSwtRotationUtil: TObject;
begin
  Result := TImageSwtRotationUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageSwtRotationUtil, 'org.allbinary.media.image.ImageSwtRotationUtil', @abConstructTImageSwtRotationUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TImageSwtRotationUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.image.ImageSwtRotationUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

