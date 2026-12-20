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
unit OpenGLESGL11VBOImageFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, PlatformBitmapBaseFactory, PlatformTextureBaseFactory, OpenGLImageFactory;

type
  {AB:TYPES}
  TOpenGLESGL11VBOImageFactory = class(TOpenGLImageFactory)
  public
    constructor Create;
        function getInstance(image_: TImage; bitmapFactory: TPlatformBitmapBaseFactory; textureFactory: TPlatformTextureBaseFactory): TImage; override;
  end;

implementation
uses
  OpenGLESGL10Image;


{AB:CODE}

constructor TOpenGLESGL11VBOImageFactory.Create;
begin
  inherited Create;
end;
    

function TOpenGLESGL11VBOImageFactory.getInstance(image_: TImage; bitmapFactory: TPlatformBitmapBaseFactory; textureFactory: TPlatformTextureBaseFactory): TImage;
begin
        Exit(TOpenGLESGL10Image.Create(image_, bitmapFactory, textureFactory));
end;

function abConstructTOpenGLESGL11VBOImageFactory: TObject;
begin
  Result := TOpenGLESGL11VBOImageFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESGL11VBOImageFactory, 'org.allbinary.image.opengles.OpenGLESGL11VBOImageFactory', @abConstructTOpenGLESGL11VBOImageFactory);
  TJava.ClinitRan;
  {AB:END}

end.

