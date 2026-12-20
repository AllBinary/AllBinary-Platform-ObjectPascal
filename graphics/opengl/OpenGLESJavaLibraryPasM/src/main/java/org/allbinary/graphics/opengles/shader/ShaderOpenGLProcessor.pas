// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
unit ShaderOpenGLProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, OpenGLProcessor;

type
  {AB:TYPES}
  TShaderOpenGLProcessor = class(TOpenGLProcessor)
  public
        constructor Create;
        procedure process0(gl: IGL10); virtual;
        procedure process1(gl: IGL10); virtual;
        procedure process(gl: IGL10); override;
        procedure process2(gl: IGL10); virtual;
        procedure process3(gl: IGL10); virtual;
  end;

implementation

{AB:CODE}
    

constructor TShaderOpenGLProcessor.Create;
begin
    inherited Create;
end;
    

procedure TShaderOpenGLProcessor.process0(gl: IGL10);
begin
end;
    

procedure TShaderOpenGLProcessor.process1(gl: IGL10);
begin
end;
    

procedure TShaderOpenGLProcessor.process(gl: IGL10);
begin
end;
    

procedure TShaderOpenGLProcessor.process2(gl: IGL10);
begin
end;
    

procedure TShaderOpenGLProcessor.process3(gl: IGL10);
begin
end;

function abConstructTShaderOpenGLProcessor: TObject;
begin
  Result := TShaderOpenGLProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TShaderOpenGLProcessor, 'org.allbinary.graphics.opengles.shader.ShaderOpenGLProcessor', @abConstructTShaderOpenGLProcessor);
  TJava.ClinitRan;
  {AB:END}

end.

