// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
unit OpenGLUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image;

type
  {AB:TYPES}
  TOpenGLUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLUtil;
    class function abRead_instance: TOpenGLUtil; static;
    class property instance: TOpenGLUtil read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLUtil; static;
        function addImage(image_: TImage): TImage; virtual;
        procedure clear; virtual;
        procedure addRunnable(runnable: IRunnable); virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLUtil.abRead_instance: TOpenGLUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLUtil.Create;
begin
  inherited Create;
end;
    

class function TOpenGLUtil.getInstance: TOpenGLUtil;
begin
        Exit(TOpenGLUtil.instance);
end;
    

function TOpenGLUtil.addImage(image_: TImage): TImage;
begin
        Exit(image_);
end;
    

procedure TOpenGLUtil.clear;
begin
end;
    

procedure TOpenGLUtil.addRunnable(runnable: IRunnable);
begin
end;

function abConstructTOpenGLUtil: TObject;
begin
  Result := TOpenGLUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLUtil, 'org.allbinary.graphics.opengles.OpenGLUtil', @abConstructTOpenGLUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.OpenGLUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

