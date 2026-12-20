{

  AllBinary Open License Version 1
  Copyright (c) 2023 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
}
// Generated Code Do Not Modify
// package org.allbinary.media.image
unit ImageJ2MEScaleUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image;

type
  {AB:TYPES}
  TImageJ2MEScaleUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TImageJ2MEScaleUtil;
    class function abRead_instance: TImageJ2MEScaleUtil; static;
    class property instance: TImageJ2MEScaleUtil read abRead_instance;
        class function getInstance: TImageJ2MEScaleUtil; static;
        constructor Create;
        function scaleArray(images: TArray<TImage>; width: Integer; height: Integer): TArray<TImage>; virtual;
        function scale(image_: TImage; width: Integer; height: Integer): TImage; virtual;
  end;

implementation

{AB:CODE}
class procedure TImageJ2MEScaleUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TImageJ2MEScaleUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TImageJ2MEScaleUtil.abRead_instance: TImageJ2MEScaleUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TImageJ2MEScaleUtil.getInstance: TImageJ2MEScaleUtil;
begin
        Exit(TImageJ2MEScaleUtil.instance);
end;
    

constructor TImageJ2MEScaleUtil.Create;
begin
    inherited Create;
end;
    

// throws Exception
function TImageJ2MEScaleUtil.scaleArray(images: TArray<TImage>; width: Integer; height: Integer): TArray<TImage>;
var
  scaledImages: TArray<TImage>;
  index: Integer;
begin
        scaledImages := TJava.NewArray<TImage>(System.Length(images));
        index := System.Length(images);
        while (TJava.PreDec(index)) >= (0) do begin
            scaledImages[index] := Self.scale(images[index], width, height);
        end;
        Exit(scaledImages);
end;
    

// throws Exception
function TImageJ2MEScaleUtil.scale(image_: TImage; width: Integer; height: Integer): TImage;
var
  sourceWidth: Integer;
  sourceHeight: Integer;
  originalData: TArray<Integer>;
  scaledData: TArray<Integer>;
  heightRatioFactor: Integer;
  widthRatioFactor: Integer;
  scaledIndex: Integer;
  dx: Integer;
  dy: Integer;
  index2: Integer;
  index: Integer;
  scaledImage: TImage;
begin
        sourceWidth := image_.getWidth();
        sourceHeight := image_.getHeight();
        originalData := TJava.NewArray<Integer>((image_.getWidth()) * (image_.getHeight()));
        image_.getRGB(originalData, 0, image_.getWidth(), 0, 0, image_.getWidth(), image_.getHeight());
        scaledData := TJava.NewArray<Integer>((width) * (height));
        heightRatioFactor := (((8) * (sourceHeight))) div (height);
        widthRatioFactor := (((8) * (sourceWidth))) div (width);
        scaledIndex := (System.Length(scaledData)) - (1);
        
        
        index := height;
        while (TJava.PreDec(index)) >= (0) do begin
            dy := TJava.SignedRightShift(((index) * (heightRatioFactor)), 3);
            index2 := width;
            while (TJava.PreDec(index2)) >= (0) do begin
                dx := TJava.SignedRightShift(((index2) * (widthRatioFactor)), 3);
                scaledData[TJava.PostDec(scaledIndex)] := originalData[(((sourceWidth) * (dy))) + (dx)];
            end;
        end;
        scaledImage := TImage.createRGBImage(scaledData, width, height, True);
        Exit(scaledImage);
end;

function abConstructTImageJ2MEScaleUtil: TObject;
begin
  Result := TImageJ2MEScaleUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageJ2MEScaleUtil, 'org.allbinary.media.image.ImageJ2MEScaleUtil', @abConstructTImageJ2MEScaleUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TImageJ2MEScaleUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.image.ImageJ2MEScaleUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

