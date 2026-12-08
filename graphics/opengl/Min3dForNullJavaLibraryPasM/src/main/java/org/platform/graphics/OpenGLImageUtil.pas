// Generated Code Do Not Modify
// package org.platform.graphics
unit OpenGLImageUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLImageUtilBase;

type
  {AB:TYPES}
  TOpenGLImageUtil = class(TOpenGLImageUtilBase)
  public
    class var instance: TOpenGLImageUtil;
    constructor Create;
        class function getInstance: TOpenGLImageUtil; static;
  end;

implementation

{AB:CODE}

constructor TOpenGLImageUtil.Create;
begin
  inherited Create;
end;
    

class function TOpenGLImageUtil.getInstance: TOpenGLImageUtil;
begin
        Exit(TOpenGLImageUtil.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLImageUtil.instance := TOpenGLImageUtil.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.graphics.OpenGLImageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

