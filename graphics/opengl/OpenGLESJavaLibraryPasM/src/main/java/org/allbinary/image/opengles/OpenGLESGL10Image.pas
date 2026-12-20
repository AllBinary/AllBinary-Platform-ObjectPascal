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
// package org.allbinary.image.opengles
unit OpenGLESGL10Image;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL, GL10, Image, DisplayInfoSingleton, GLUtil, PlatformBitmapBaseFactory, PlatformTextureBaseFactory, OpenGLESImageDraw, OpenGLESImageProperties, OpenGLESImage;

type
  {AB:TYPES}
  TOpenGLESGL10Image = class; {AB:FORWARD}
  TOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 = class; {AB:FORWARD}
  TOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 = class(TOpenGLESImageDraw)
  public
    jouter: TOpenGLESGL10Image;
    glUtil: TGLUtil;
    displayInfoSingleton: TDisplayInfoSingleton;
    textureVertexFloatBuffer: TFloatBuffer;
    regionTextureRectangleFloatArray: TArray<Single>;
    regionTextureVertexFloatBuffer: TFloatBuffer;
    regionRectangleFloatArray: TArray<Single>;
    regionRectangleVertexFloatBuffer: TFloatBuffer;
    openGLESImageProperties: TOpenGLESImageProperties;
    procedure InitFields;
        constructor Create(jouter: TOpenGLESGL10Image);
        procedure drawRegion(gl_: IGL10; viewHeight: Integer; x_src: Single; y_src: Single; width: Single; height: Single; x: Integer; y: Integer; z: Integer); override;
        procedure draw(gl_: IGL10; x: Integer; y: Integer; z: Integer); override;
  end;
  TOpenGLESGL10Image = class(TOpenGLESImage)
  public
    textureVertexFloatBuffer: TFloatBuffer;
    realOpenGLESImageDraw: TOpenGLESImageDraw;
    openGLESImageDraw: TOpenGLESImageDraw;
    procedure InitFields;
        constructor Create(image_: TImage; bitmapFactory: TPlatformBitmapBaseFactory; textureFactory: TPlatformTextureBaseFactory);
        procedure initVertices; virtual;
        procedure set_(gl_: IGL); override;
        procedure drawRegion(gl_: IGL10; viewHeight: Integer; x_src: Single; y_src: Single; width: Single; height: Single; x: Integer; y: Integer; z: Integer); override;
        procedure draw(gl_: IGL10; x: Integer; y: Integer; z: Integer); override;
  end;

implementation
uses
  OpenGLESImageProcessor, OpenGLLogUtil;


{AB:CODE}

procedure TOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.InitFields;
begin
  
  
  
  
  
  
  
  
  
end;
    

    constructor TOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.Create(jouter: TOpenGLESGL10Image);
begin
            inherited Create();
            InitFields;
            Self.jouter := jouter;
            Self.glUtil := TGLUtil.getInstance();
            Self.displayInfoSingleton := TDisplayInfoSingleton.getInstance();
            Self.textureVertexFloatBuffer := jouter.textureVertexFloatBuffer;
            Self.regionTextureRectangleFloatArray := TJava.NewArray<Single>(8);
            Self.regionTextureVertexFloatBuffer := TByteBuffer.allocateDirect(((4) * (4)) * (2)).order(TByteOrder.nativeOrder()).asFloatBuffer();
            Self.regionRectangleFloatArray := [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0];
            Self.regionRectangleVertexFloatBuffer := TByteBuffer.allocateDirect(((4) * (4)) * (3)).order(TByteOrder.nativeOrder()).asFloatBuffer();
            Self.openGLESImageProperties := jouter.openGLESImageProperties;
end;
    

    procedure TOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.drawRegion(gl_: IGL10; viewHeight: Integer; x_src: Single; y_src: Single; width: Single; height: Single; x: Integer; y: Integer; z: Integer);
var
  imageWidth: Integer;
  imageHeight: Integer;
  u_center: Single;
  v_center: Single;
  imageProcessor: TOpenGLESImageProcessor;
begin
            imageWidth := Self.jouter.getWidth();
            imageHeight := Self.jouter.getHeight();
            Self.regionRectangleFloatArray[7] := viewHeight;
            Self.regionRectangleFloatArray[1] := (Self.regionRectangleFloatArray[7]) - (height);
            Self.regionRectangleFloatArray[3] := width;
            Self.regionRectangleFloatArray[4] := Self.regionRectangleFloatArray[1];
            Self.regionRectangleFloatArray[9] := Self.regionRectangleFloatArray[3];
            Self.regionRectangleFloatArray[10] := Self.regionRectangleFloatArray[7];
            Self.regionTextureRectangleFloatArray[0] := (x_src) / (imageWidth);
            Self.regionTextureRectangleFloatArray[1] := (((y_src) + (height))) / (imageHeight);
            Self.regionTextureRectangleFloatArray[2] := (((x_src) + (width))) / (imageWidth);
            Self.regionTextureRectangleFloatArray[3] := Self.regionTextureRectangleFloatArray[1];
            Self.regionTextureRectangleFloatArray[4] := Self.regionTextureRectangleFloatArray[0];
            Self.regionTextureRectangleFloatArray[5] := (y_src) / (imageHeight);
            Self.regionTextureRectangleFloatArray[6] := Self.regionTextureRectangleFloatArray[2];
            Self.regionTextureRectangleFloatArray[7] := Self.regionTextureRectangleFloatArray[5];
            u_center := (((Self.regionTextureRectangleFloatArray[0]) + (Self.regionTextureRectangleFloatArray[2]))) / (2.0);
            v_center := (((Self.regionTextureRectangleFloatArray[5]) + (Self.regionTextureRectangleFloatArray[1]))) / (2.0);
            Self.glUtil.rotateUVs(Self.regionTextureRectangleFloatArray, (1.0 * (-Self.openGLESImageProperties.angle)), u_center, v_center);
            gl_.glPushMatrix();
            imageProcessor := Self.jouter.imageProcessor;
            Self.jouter.openGLESImageTranslate.translate(gl_, Self.jouter, x, -y);
            imageProcessor.scale(gl_, Self.openGLESImageProperties.scaleX, Self.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl_, Self.openGLESImageProperties.redf, Self.openGLESImageProperties.greenf, Self.openGLESImageProperties.bluef, Self.openGLESImageProperties.alphaf);
            Self.jouter.openGLESImageTranslate.translate2(gl_, Self.jouter);
            Self.regionRectangleVertexFloatBuffer.put(Self.regionRectangleFloatArray);
            Self.glUtil.position(Self.regionRectangleVertexFloatBuffer, 0);
            gl_.glVertexPointer(3, IGL10.GL_FLOAT, 0, Self.regionRectangleVertexFloatBuffer);
            gl_.glEnableClientState(IGL10.GL_VERTEX_ARRAY);
            gl_.glEnable(IGL10.GL_TEXTURE_2D);
            gl_.glBindTexture(IGL10.GL_TEXTURE_2D, Self.openGLESImageProperties.textureID);
            gl_.glEnableClientState(IGL10.GL_TEXTURE_COORD_ARRAY);
            Self.regionTextureVertexFloatBuffer.put(Self.regionTextureRectangleFloatArray);
            Self.glUtil.position(Self.regionTextureVertexFloatBuffer, 0);
            gl_.glTexCoordPointer(2, IGL10.GL_FLOAT, 0, Self.regionTextureVertexFloatBuffer);
            gl_.glDrawArrays(IGL10.GL_TRIANGLE_STRIP, 0, 4);
            gl_.glDisableClientState(IGL10.GL_VERTEX_ARRAY);
            gl_.glDisableClientState(IGL10.GL_TEXTURE_COORD_ARRAY);
            gl_.glDisable(IGL10.GL_TEXTURE_2D);
            gl_.glPopMatrix();
end;
    

    procedure TOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.draw(gl_: IGL10; x: Integer; y: Integer; z: Integer);
var
  width: Integer;
  height: Integer;
  imageProcessor: TOpenGLESImageProcessor;
begin
            width := Self.jouter.getWidth();
            height := Self.jouter.getHeight();
            Self.regionRectangleFloatArray[7] := (1.0 * (Self.displayInfoSingleton.getLastHeight()));
            Self.regionRectangleFloatArray[1] := (Self.regionRectangleFloatArray[7]) - (height);
            Self.regionRectangleFloatArray[3] := width;
            Self.regionRectangleFloatArray[4] := Self.regionRectangleFloatArray[1];
            Self.regionRectangleFloatArray[9] := Self.regionRectangleFloatArray[3];
            Self.regionRectangleFloatArray[10] := Self.regionRectangleFloatArray[7];
            Self.regionTextureRectangleFloatArray[0] := 0.0;
            Self.regionTextureRectangleFloatArray[1] := 1.0;
            Self.regionTextureRectangleFloatArray[2] := 1.0;
            Self.regionTextureRectangleFloatArray[3] := 1.0;
            Self.regionTextureRectangleFloatArray[4] := 0.0;
            Self.regionTextureRectangleFloatArray[5] := 0.0;
            Self.regionTextureRectangleFloatArray[6] := 1.0;
            Self.regionTextureRectangleFloatArray[7] := 0.0;
            gl_.glPushMatrix();
            Self.jouter.openGLESImageTranslate.translate(gl_, Self.jouter, x, -y);
            imageProcessor := Self.jouter.imageProcessor;
            imageProcessor.scale(gl_, Self.openGLESImageProperties.scaleX, Self.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl_, Self.openGLESImageProperties.redf, Self.openGLESImageProperties.greenf, Self.openGLESImageProperties.bluef, Self.openGLESImageProperties.alphaf);
            Self.jouter.openGLESImageTranslate.translate2(gl_, Self.jouter);
            Self.regionRectangleVertexFloatBuffer.put(Self.regionRectangleFloatArray);
            Self.glUtil.position(Self.regionRectangleVertexFloatBuffer, 0);
            gl_.glVertexPointer(3, IGL10.GL_FLOAT, 0, Self.regionRectangleVertexFloatBuffer);
            gl_.glEnableClientState(IGL10.GL_VERTEX_ARRAY);
            gl_.glEnable(IGL10.GL_TEXTURE_2D);
            gl_.glBindTexture(IGL10.GL_TEXTURE_2D, Self.openGLESImageProperties.textureID);
            gl_.glEnableClientState(IGL10.GL_TEXTURE_COORD_ARRAY);
            Self.glUtil.rotateUVs(Self.regionTextureRectangleFloatArray, (1.0 * (-Self.openGLESImageProperties.angle)), 0.5, 0.5);
            Self.glUtil.position(Self.textureVertexFloatBuffer, 0);
            Self.textureVertexFloatBuffer.put(Self.regionTextureRectangleFloatArray);
            Self.glUtil.position(Self.textureVertexFloatBuffer, 0);
            gl_.glTexCoordPointer(2, IGL10.GL_FLOAT, 0, Self.textureVertexFloatBuffer);
            gl_.glDrawArrays(IGL10.GL_TRIANGLE_STRIP, 0, 4);
            gl_.glDisableClientState(IGL10.GL_VERTEX_ARRAY);
            gl_.glDisableClientState(IGL10.GL_TEXTURE_COORD_ARRAY);
            gl_.glDisable(IGL10.GL_TEXTURE_2D);
            gl_.glPopMatrix();
end;

procedure TOpenGLESGL10Image.InitFields;
begin
  Self.textureVertexFloatBuffer := TByteBuffer.allocateDirect(((4) * (4)) * (2)).order(TByteOrder.nativeOrder()).asFloatBuffer();
  Self.realOpenGLESImageDraw := TOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.Create(Self);
  Self.openGLESImageDraw := TOpenGLESImageDraw.getInstance();
end;
    

constructor TOpenGLESGL10Image.Create(image_: TImage; bitmapFactory: TPlatformBitmapBaseFactory; textureFactory: TPlatformTextureBaseFactory);
begin
        inherited Create(image_, bitmapFactory, textureFactory);
        InitFields;
        Self.initVertices();
end;
    

procedure TOpenGLESGL10Image.initVertices;
begin
        Self.textureVertexFloatBuffer.put(0.0);
        Self.textureVertexFloatBuffer.put(1.0);
        Self.textureVertexFloatBuffer.put(1.0);
        Self.textureVertexFloatBuffer.put(1.0);
        Self.textureVertexFloatBuffer.put(0.0);
        Self.textureVertexFloatBuffer.put(0.0);
        Self.textureVertexFloatBuffer.put(1.0);
        Self.textureVertexFloatBuffer.put(0.0);
        Self.textureVertexFloatBuffer.rewind();
end;
    

procedure TOpenGLESGL10Image.set_(gl_: IGL);
var
  gl10_: IGL10;
begin
        gl10_ := (TJava.ToObject(gl_) as IGL10);
        if inherited initTexture(gl10_) then begin
            Self.textureFactory.load(gl10_, IGL10.GL_TEXTURE_2D, 0, Self, 0, True);
            gl10_.glDisable(IGL10.GL_TEXTURE_2D);
            Self.openGLESImageDraw := Self.realOpenGLESImageDraw;
            TOpenGLLogUtil.getInstance().logError(gl10_, Self);
        end;
end;
    

procedure TOpenGLESGL10Image.drawRegion(gl_: IGL10; viewHeight: Integer; x_src: Single; y_src: Single; width: Single; height: Single; x: Integer; y: Integer; z: Integer);
begin
        Self.openGLESImageDraw.drawRegion(gl_, viewHeight, x_src, y_src, width, height, x, y, z);
end;
    

procedure TOpenGLESGL10Image.draw(gl_: IGL10; x: Integer; y: Integer; z: Integer);
begin
        Self.openGLESImageDraw.draw(gl_, x, y, z);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESGL10Image, 'org.allbinary.image.opengles.OpenGLESGL10Image', nil);
  TJava.ClinitRan;
  {AB:END}

end.

