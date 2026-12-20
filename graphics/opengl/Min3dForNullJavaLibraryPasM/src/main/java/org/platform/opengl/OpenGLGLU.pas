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
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLGLU;
    class function abRead_instance: TOpenGLGLU; static;
    class property instance: TOpenGLGLU read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLGLU; static;
        procedure gluLookAt(gl: IGL10; eyeX: Single; eyeY: Single; eyeZ: Single; centerX: Single; centerY: Single; centerZ: Single; upX: Single; upY: Single; upZ: Single); virtual;
        function gluProject(gl: IGL10; objX: Single; objY: Single; objZ: Single; model: TArray<Single>; modelOffset: Integer; project: TArray<Single>; projectOffset: Integer; view: TArray<Integer>; viewOffset: Integer; win: TArray<Single>; winOffset: Integer): Integer; virtual;
        function gluUnProject(gl: IGL10; winX: Single; winY: Single; winZ: Single; model: TArray<Single>; modelOffset: Integer; project: TArray<Single>; projectOffset: Integer; view: TArray<Integer>; viewOffset: Integer; obj: TArray<Single>; objOffset: Integer): Integer; virtual;
        procedure glFrustumf(gl: IGL10; lt: Single; rt: Single; btm: Single; top: Single; zNear: Single; zFar: Single); virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLGLU.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLGLU.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLGLU.abRead_instance: TOpenGLGLU;
begin
  abInitStatics();
  Result := abValue_instance;
end;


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

function abConstructTOpenGLGLU: TObject;
begin
  Result := TOpenGLGLU.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLGLU, 'org.platform.opengl.OpenGLGLU', @abConstructTOpenGLGLU);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLGLU.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.opengl.OpenGLGLU', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

