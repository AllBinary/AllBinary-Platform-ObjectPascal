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
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLImageUtil;
    class function abRead_instance: TOpenGLImageUtil; static;
    class property instance: TOpenGLImageUtil read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLImageUtil; static;
  end;

implementation

{AB:CODE}
class procedure TOpenGLImageUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLImageUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLImageUtil.abRead_instance: TOpenGLImageUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLImageUtil.Create;
begin
  inherited Create;
end;
    

class function TOpenGLImageUtil.getInstance: TOpenGLImageUtil;
begin
        Exit(TOpenGLImageUtil.instance);
end;

function abConstructTOpenGLImageUtil: TObject;
begin
  Result := TOpenGLImageUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLImageUtil, 'org.platform.graphics.OpenGLImageUtil', @abConstructTOpenGLImageUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLImageUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.graphics.OpenGLImageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

