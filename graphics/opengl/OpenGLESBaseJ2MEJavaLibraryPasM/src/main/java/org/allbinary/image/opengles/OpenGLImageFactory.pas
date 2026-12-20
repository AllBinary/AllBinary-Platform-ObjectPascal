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
unit OpenGLImageFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, PlatformBitmapBaseFactory, PlatformTextureBaseFactory;

type
  {AB:TYPES}
  TOpenGLImageFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_OPENGL_IMAGE_FACTORY: TOpenGLImageFactory;
    class function abRead_NULL_OPENGL_IMAGE_FACTORY: TOpenGLImageFactory; static;
    class property NULL_OPENGL_IMAGE_FACTORY: TOpenGLImageFactory read abRead_NULL_OPENGL_IMAGE_FACTORY;
    constructor Create;
        function getInstance(image_: TImage; bitmapFactory: TPlatformBitmapBaseFactory; textureFactory: TPlatformTextureBaseFactory): TImage; virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLImageFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_OPENGL_IMAGE_FACTORY := TOpenGLImageFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLImageFactory.abRead_NULL_OPENGL_IMAGE_FACTORY: TOpenGLImageFactory;
begin
  abInitStatics();
  Result := abValue_NULL_OPENGL_IMAGE_FACTORY;
end;


constructor TOpenGLImageFactory.Create;
begin
  inherited Create;
end;
    

function TOpenGLImageFactory.getInstance(image_: TImage; bitmapFactory: TPlatformBitmapBaseFactory; textureFactory: TPlatformTextureBaseFactory): TImage;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTOpenGLImageFactory: TObject;
begin
  Result := TOpenGLImageFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLImageFactory, 'org.allbinary.image.opengles.OpenGLImageFactory', @abConstructTOpenGLImageFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLImageFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLImageFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

