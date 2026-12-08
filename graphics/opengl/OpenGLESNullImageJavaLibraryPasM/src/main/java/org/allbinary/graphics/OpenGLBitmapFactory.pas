// Generated Code Do Not Modify
// package org.allbinary.graphics
unit OpenGLBitmapFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, PlatformBitmapBase, PlatformBitmapBaseFactory, OpenGLBitmapConfig, OpenGLBitmap;

type
  {AB:TYPES}
  TOpenGLBitmapFactory = class(TPlatformBitmapBaseFactory)
  public
    ARGB_8888: TOpenGLBitmapConfig;
    class var instance: TOpenGLBitmapFactory;
    procedure InitFields;
    constructor Create;
        class function getInstance: TOpenGLBitmapFactory; static;
        function createBitmap(width: Integer; height: Integer; config: TOpenGLBitmapConfig): TOpenGLBitmap; overload; virtual;
        function decodeStream(inputStream: TInputStream): TOpenGLBitmap; virtual;
        function createBitmap(image_: TImage): TPlatformBitmapBase; overload; override;
  end;

implementation
uses
  NullUtil;


{AB:CODE}

procedure TOpenGLBitmapFactory.InitFields;
begin
  Self.ARGB_8888 := TOpenGLBitmapConfig.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT));
end;

constructor TOpenGLBitmapFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOpenGLBitmapFactory.getInstance: TOpenGLBitmapFactory;
begin
        Exit(TOpenGLBitmapFactory.instance);
end;
    

function TOpenGLBitmapFactory.createBitmap(width: Integer; height: Integer; config: TOpenGLBitmapConfig): TOpenGLBitmap;
begin
        Exit(TOpenGLBitmap.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT)));
end;
    

// throws IOException
function TOpenGLBitmapFactory.decodeStream(inputStream: TInputStream): TOpenGLBitmap;
begin
        Exit(TOpenGLBitmap.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT)));
end;
    

function TOpenGLBitmapFactory.createBitmap(image_: TImage): TPlatformBitmapBase;
begin
        Exit(TOpenGLBitmap.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT)));
end;

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLBitmapFactory.instance := TOpenGLBitmapFactory.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.OpenGLBitmapFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

