// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
unit NullOpenGLProcessorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLProcessor;

type
  {AB:TYPES}
  TNullOpenGLProcessorFactory = class(TObject)
  public
    class var instance: TOpenGLProcessor;
    constructor Create;
        class function getInstance: TOpenGLProcessor; static;
  end;

implementation

{AB:CODE}

constructor TNullOpenGLProcessorFactory.Create;
begin
  inherited Create;
end;
    

class function TNullOpenGLProcessorFactory.getInstance: TOpenGLProcessor;
begin
        Exit(TNullOpenGLProcessorFactory.instance);
end;

function abConstructTNullOpenGLProcessorFactory: TObject;
begin
  Result := TNullOpenGLProcessorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullOpenGLProcessorFactory, 'org.allbinary.graphics.opengles.NullOpenGLProcessorFactory', @abConstructTNullOpenGLProcessorFactory);
  try
  TNullOpenGLProcessorFactory.instance := TOpenGLProcessor.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.NullOpenGLProcessorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

