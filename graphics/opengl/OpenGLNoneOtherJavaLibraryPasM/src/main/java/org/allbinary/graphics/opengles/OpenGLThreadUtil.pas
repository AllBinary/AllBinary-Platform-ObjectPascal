// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
unit OpenGLThreadUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOpenGLThreadUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLThreadUtil;
    class function abRead_instance: TOpenGLThreadUtil; static;
    class property instance: TOpenGLThreadUtil read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLThreadUtil; static;
        procedure set_(glSurfaceView: TObject); virtual;
        procedure onPause; virtual;
        procedure onResume; virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLThreadUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLThreadUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLThreadUtil.abRead_instance: TOpenGLThreadUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLThreadUtil.Create;
begin
  inherited Create;
end;
    

class function TOpenGLThreadUtil.getInstance: TOpenGLThreadUtil;
begin
        Exit(TOpenGLThreadUtil.instance);
end;
    

procedure TOpenGLThreadUtil.set_(glSurfaceView: TObject);
begin
end;
    

procedure TOpenGLThreadUtil.onPause;
begin
end;
    

procedure TOpenGLThreadUtil.onResume;
begin
end;

function abConstructTOpenGLThreadUtil: TObject;
begin
  Result := TOpenGLThreadUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLThreadUtil, 'org.allbinary.graphics.opengles.OpenGLThreadUtil', @abConstructTOpenGLThreadUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLThreadUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.OpenGLThreadUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

