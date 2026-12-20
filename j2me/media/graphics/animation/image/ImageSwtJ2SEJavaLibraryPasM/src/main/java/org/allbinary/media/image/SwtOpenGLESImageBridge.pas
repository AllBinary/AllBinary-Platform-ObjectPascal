// Generated Code Do Not Modify
// package org.allbinary.media.image
unit SwtOpenGLESImageBridge;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, OpenGLUtil, OpenGLESImage, OpenGLESImageExclusionUtil;

type
  {AB:TYPES}
  //  Shares image operations between the SWT and OpenGL implementations. 
  TSwtOpenGLESImageBridge = class(TObject)
  public
        constructor Create;
        class function addImage(util: TOpenGLUtil; image_: TImage): TImage; static;
        class function isCustomScaling(util: TOpenGLESImageExclusionUtil; image_: TImage): Boolean; static;
        class function getOpenGLESImage(image_: TImage): TOpenGLESImage; static;
        class function getBitmapImage(image_: TOpenGLESImage): TImage; static;
        class function asImage(image_: TOpenGLESImage): TImage; static;
  end;

implementation

{AB:CODE}
    

constructor TSwtOpenGLESImageBridge.Create;
begin
    inherited Create;
end;
    

class function TSwtOpenGLESImageBridge.addImage(util: TOpenGLUtil; image_: TImage): TImage;
begin
        Exit(util.addImage(image_));
end;
    

class function TSwtOpenGLESImageBridge.isCustomScaling(util: TOpenGLESImageExclusionUtil; image_: TImage): Boolean;
begin
        Exit(util.isCustomScaling(image_));
end;
    

class function TSwtOpenGLESImageBridge.getOpenGLESImage(image_: TImage): TOpenGLESImage;
begin
        Exit(TOpenGLESImage(TJava.ToObject(image_)));
end;
    

class function TSwtOpenGLESImageBridge.getBitmapImage(image_: TOpenGLESImage): TImage;
begin
        Exit(image_.openGLBitmap.getImage());
end;
    

class function TSwtOpenGLESImageBridge.asImage(image_: TOpenGLESImage): TImage;
begin
        Exit(image_);
end;

function abConstructTSwtOpenGLESImageBridge: TObject;
begin
  Result := TSwtOpenGLESImageBridge.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSwtOpenGLESImageBridge, 'org.allbinary.media.image.SwtOpenGLESImageBridge', @abConstructTSwtOpenGLESImageBridge);
  TJava.ClinitRan;
  {AB:END}

end.

