// Generated Code Do Not Modify
// package org.platform.opengl
unit OpenGLGLU;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10;

type
  {AB:TYPES}
  TOpenGLGLU = class(TObject)
  public
    class var instance: TOpenGLGLU;
    constructor Create;
        class function getInstance: TOpenGLGLU; static;
        procedure gluLookAt(gl: IGL10; eyeX: Single; eyeY: Single; eyeZ: Single; centerX: Single; centerY: Single; centerZ: Single; upX: Single; upY: Single; upZ: Single); virtual;
        function gluProject(gl: IGL10; objX: Single; objY: Single; objZ: Single; model: TArray<Single>; modelOffset: Integer; project: TArray<Single>; projectOffset: Integer; view: TArray<Integer>; viewOffset: Integer; win: TArray<Single>; winOffset: Integer): Integer; virtual;
        function gluUnProject(gl: IGL10; winX: Single; winY: Single; winZ: Single; model: TArray<Single>; modelOffset: Integer; project: TArray<Single>; projectOffset: Integer; view: TArray<Integer>; viewOffset: Integer; obj: TArray<Single>; objOffset: Integer): Integer; virtual;
        procedure glFrustumf(gl: IGL10; lt: Single; rt: Single; btm: Single; top: Single; zNear: Single; zFar: Single); virtual;
  end;

implementation

{AB:CODE}

constructor TOpenGLGLU.Create;
begin
  inherited Create;
end;
    

class function TOpenGLGLU.getInstance: TOpenGLGLU;
begin
        Exit(TOpenGLGLU.instance);
end;
    

procedure TOpenGLGLU.gluLookAt(gl: IGL10; eyeX: Single; eyeY: Single; eyeZ: Single; centerX: Single; centerY: Single; centerZ: Single; upX: Single; upY: Single; upZ: Single);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLGLU.gluProject(gl: IGL10; objX: Single; objY: Single; objZ: Single; model: TArray<Single>; modelOffset: Integer; project: TArray<Single>; projectOffset: Integer; view: TArray<Integer>; viewOffset: Integer; win: TArray<Single>; winOffset: Integer): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLGLU.gluUnProject(gl: IGL10; winX: Single; winY: Single; winZ: Single; model: TArray<Single>; modelOffset: Integer; project: TArray<Single>; projectOffset: Integer; view: TArray<Integer>; viewOffset: Integer; obj: TArray<Single>; objOffset: Integer): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLGLU.glFrustumf(gl: IGL10; lt: Single; rt: Single; btm: Single; top: Single; zNear: Single; zFar: Single);
begin
        raise SysUtils.Exception.Create('');
end;

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLGLU.instance := TOpenGLGLU.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.opengl.OpenGLGLU', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

