// Generated Code Do Not Modify
// package javax.microedition.khronos.egl
unit EGLConfig;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TEGLConfig = class(TObject)
  public
        constructor Create;
  end;

implementation

{AB:CODE}
    

constructor TEGLConfig.Create;
begin
    inherited Create;
        raise SysUtils.Exception.Create('');
end;

function abConstructTEGLConfig: TObject;
begin
  Result := TEGLConfig.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TEGLConfig, 'javax.microedition.khronos.egl.EGLConfig', @abConstructTEGLConfig);
  TJava.ClinitRan;
  {AB:END}

end.

