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
unit ImageRotationUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, Features, ImageSwtRotationUtil;

type
  {AB:TYPES}
  TImageRotationUtil = class(TObject)
  public
    imageSwtRotationUtil: TImageSwtRotationUtil;
    features: TFeatures;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TImageRotationUtil;
    class function abRead_instance: TImageRotationUtil; static;
    class property instance: TImageRotationUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TImageRotationUtil; static;
        constructor Create;
        procedure rotateImage(originalImage: TImage; image_: TImage; totalAngle: Integer); virtual;
        function createRotatedImage(originalImage: TImage; rotationInDegrees: Integer): TImage; virtual;
  end;

implementation
uses
  SwtOpenGLESImageBridge, SwtGraphicsImage, OpenGLFeatureFactory, OpenGLESImage, PreLogUtil, GC, SwtImmutableImage, SwtMutableImage;


{AB:CODE}

procedure TImageRotationUtil.InitFields;
begin
  Self.imageSwtRotationUtil := TImageSwtRotationUtil.getInstance();
  Self.features := TFeatures.getInstance();
end;
class procedure TImageRotationUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TImageRotationUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TImageRotationUtil.abRead_instance: TImageRotationUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TImageRotationUtil.getInstance: TImageRotationUtil;
begin
        Exit(TImageRotationUtil.instance);
end;
    

constructor TImageRotationUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TImageRotationUtil.rotateImage(originalImage: TImage; image_: TImage; totalAngle: Integer);
var
  originalImage2: TImage;
  openGLESImage_: TOpenGLESImage;
  originalSwtImage: TSwtGraphicsImage;
  gc_: TGC;
  copySwtImage: TSwtGraphicsImage;
  swtImage: TSwtMutableImage;
begin
        originalImage2 := originalImage;
        if Self.features.isFeature(TOpenGLFeatureFactory.getInstance().OPENGL) then begin
            if (image_.getType()) >= (TOpenGLESImage.TYPE_) then begin
                openGLESImage_ := TSwtOpenGLESImageBridge.getOpenGLESImage(image_);
                openGLESImage_.openGLESImageProperties.angle := totalAngle;
                Exit;
            end else begin
                TPreLogUtil.put('OpenGL but image is: ' + TJava.ToString(image_) + ' type: ' + TJava.ToString(image_.getType()), TJava.Box(Self), 'rotateImage');
            end;
        end;
        originalSwtImage := (TSwtGraphicsImage(TJava.ToObject(originalImage2.getImage())));
        gc_ := nil;
        copySwtImage := nil;
        if image_.isMutable() then begin
            swtImage := TSwtMutableImage(TJava.ToObject(image_));
            copySwtImage := TSwtGraphicsImage(TJava.ToObject(swtImage.getImage()));
            gc_ := swtImage.getGc();
            Self.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc_, totalAngle);
        end else begin
            TPreLogUtil.put('No rotation for: ' + image_.toString(), TJava.Box(Self), 'rotateImage');
        end;
end;
    

// throws Exception
function TImageRotationUtil.createRotatedImage(originalImage: TImage; rotationInDegrees: Integer): TImage;
begin
        Exit(originalImage);
end;

function abConstructTImageRotationUtil: TObject;
begin
  Result := TImageRotationUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageRotationUtil, 'org.allbinary.media.image.ImageRotationUtil', @abConstructTImageRotationUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TImageRotationUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.image.ImageRotationUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

