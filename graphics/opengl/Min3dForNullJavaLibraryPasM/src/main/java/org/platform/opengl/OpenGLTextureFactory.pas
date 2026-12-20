// Generated Code Do Not Modify
// package org.platform.opengl
unit OpenGLTextureFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, Image, PlatformTextureBaseFactory, OpenGLGLUUtils;

type
  {AB:TYPES}
  TOpenGLTextureFactory = class(TPlatformTextureBaseFactory)
  public
    gluUtils: TOpenGLGLUUtils;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLTextureFactory;
    class function abRead_instance: TOpenGLTextureFactory; static;
    class property instance: TOpenGLTextureFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TOpenGLTextureFactory; static;
        constructor Create;
        procedure load(gl: IGL10; target: Integer; level: Integer; image_: TImage; border: Integer; flip: Boolean); override;
  end;

implementation

{AB:CODE}

procedure TOpenGLTextureFactory.InitFields;
begin
  Self.gluUtils := TOpenGLGLUUtils.getInstance();
end;
class procedure TOpenGLTextureFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLTextureFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLTextureFactory.abRead_instance: TOpenGLTextureFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TOpenGLTextureFactory.getInstance: TOpenGLTextureFactory;
begin
        Exit(TOpenGLTextureFactory.instance);
end;
    

constructor TOpenGLTextureFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TOpenGLTextureFactory.load(gl: IGL10; target: Integer; level: Integer; image_: TImage; border: Integer; flip: Boolean);
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTOpenGLTextureFactory: TObject;
begin
  Result := TOpenGLTextureFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLTextureFactory, 'org.platform.opengl.OpenGLTextureFactory', @abConstructTOpenGLTextureFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLTextureFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.opengl.OpenGLTextureFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

