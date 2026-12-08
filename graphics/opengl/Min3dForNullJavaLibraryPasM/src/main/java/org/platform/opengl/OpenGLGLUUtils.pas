// Generated Code Do Not Modify
// package org.platform.opengl
unit OpenGLGLUUtils;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, OpenGLBitmap, OpenGLESImage;

type
  {AB:TYPES}
  TOpenGLGLUUtils = class(TObject)
  public
    class var instance: TOpenGLGLUUtils;
    constructor Create;
        class function getInstance: TOpenGLGLUUtils; static;
        function makeByteBuffer(bmp: TOpenGLBitmap; flip: Boolean): TByteBuffer; virtual;
        procedure texImage2D(gl: IGL10; glVersion: string; target: Integer; level: Integer; generateMipMap: Boolean; openGLESImage_: TOpenGLESImage; border: Integer; flip: Boolean); overload; virtual;
        procedure texImage2D(gl: IGL10; glVersion: string; target: Integer; level: Integer; generateMipMap: Boolean; bitmap: TOpenGLBitmap; border: Integer; flip: Boolean); overload; virtual;
  end;

implementation

{AB:CODE}

constructor TOpenGLGLUUtils.Create;
begin
  inherited Create;
end;
    

class function TOpenGLGLUUtils.getInstance: TOpenGLGLUUtils;
begin
        Exit(TOpenGLGLUUtils.instance);
end;
    

function TOpenGLGLUUtils.makeByteBuffer(bmp: TOpenGLBitmap; flip: Boolean): TByteBuffer;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLGLUUtils.texImage2D(gl: IGL10; glVersion: string; target: Integer; level: Integer; generateMipMap: Boolean; openGLESImage_: TOpenGLESImage; border: Integer; flip: Boolean);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLGLUUtils.texImage2D(gl: IGL10; glVersion: string; target: Integer; level: Integer; generateMipMap: Boolean; bitmap: TOpenGLBitmap; border: Integer; flip: Boolean);
begin
        raise SysUtils.Exception.Create('');
end;

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLGLUUtils.instance := TOpenGLGLUUtils.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.opengl.OpenGLGLUUtils', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

