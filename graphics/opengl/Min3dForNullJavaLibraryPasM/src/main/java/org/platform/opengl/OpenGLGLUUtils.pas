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
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLGLUUtils;
    class function abRead_instance: TOpenGLGLUUtils; static;
    class property instance: TOpenGLGLUUtils read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLGLUUtils; static;
        function makeByteBuffer(bmp: TOpenGLBitmap; flip: Boolean): TByteBuffer; virtual;
        procedure texImage2D(gl: IGL10; glVersion: string; target: Integer; level: Integer; generateMipMap: Boolean; openGLESImage_: TOpenGLESImage; border: Integer; flip: Boolean); overload; virtual;
        procedure texImage2D(gl: IGL10; glVersion: string; target: Integer; level: Integer; generateMipMap: Boolean; bitmap: TOpenGLBitmap; border: Integer; flip: Boolean); overload; virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLGLUUtils.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLGLUUtils.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLGLUUtils.abRead_instance: TOpenGLGLUUtils;
begin
  abInitStatics();
  Result := abValue_instance;
end;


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

function abConstructTOpenGLGLUUtils: TObject;
begin
  Result := TOpenGLGLUUtils.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLGLUUtils, 'org.platform.opengl.OpenGLGLUUtils', @abConstructTOpenGLGLUUtils);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLGLUUtils.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.opengl.OpenGLGLUUtils', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

