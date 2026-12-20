// Generated Code Do Not Modify
// package org.allbinary.image.opengles
unit OpenGLStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOpenGLStrings = class(TObject)
  public
    GL_ERROR_LABEL: string;
    SET_: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLStrings;
    class function abRead_instance: TOpenGLStrings; static;
    class property instance: TOpenGLStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TOpenGLStrings; static;
  end;

implementation

{AB:CODE}

procedure TOpenGLStrings.InitFields;
begin
  Self.GL_ERROR_LABEL := 'GLError: ';
  Self.SET_ := 'set(GL10)';
end;
class procedure TOpenGLStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLStrings.abRead_instance: TOpenGLStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOpenGLStrings.getInstance: TOpenGLStrings;
begin
        Exit(TOpenGLStrings.instance);
end;

function abConstructTOpenGLStrings: TObject;
begin
  Result := TOpenGLStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLStrings, 'org.allbinary.image.opengles.OpenGLStrings', @abConstructTOpenGLStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

