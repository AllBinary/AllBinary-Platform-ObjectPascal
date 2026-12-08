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
    class var instance: TOpenGLStrings;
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

constructor TOpenGLStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOpenGLStrings.getInstance: TOpenGLStrings;
begin
        Exit(TOpenGLStrings.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLStrings.instance := TOpenGLStrings.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

