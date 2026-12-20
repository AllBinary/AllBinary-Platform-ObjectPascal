{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
unit ShaderUpdater;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, EGLConfig, GL10, RendererStrings, CommonStrings;

type
  {AB:TYPES}
  TShaderUpdater = class(TObject)
  public
    commonStrings: TCommonStrings;
    rendererStrings: TRendererStrings;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TShaderUpdater;
    class function abRead_instance: TShaderUpdater; static;
    class property instance: TShaderUpdater read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TShaderUpdater; static;
        procedure onSurfaceCreated(gl: IGL10; eglConfig_: TEGLConfig); virtual;
  end;

implementation

{AB:CODE}

procedure TShaderUpdater.InitFields;
begin
  Self.commonStrings := TCommonStrings.getInstance();
  Self.rendererStrings := TRendererStrings.getInstance();
end;
class procedure TShaderUpdater.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TShaderUpdater.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TShaderUpdater.abRead_instance: TShaderUpdater;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TShaderUpdater.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TShaderUpdater.getInstance: TShaderUpdater;
begin
        Exit(TShaderUpdater.instance);
end;
    

procedure TShaderUpdater.onSurfaceCreated(gl: IGL10; eglConfig_: TEGLConfig);
begin
end;

function abConstructTShaderUpdater: TObject;
begin
  Result := TShaderUpdater.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TShaderUpdater, 'org.allbinary.graphics.opengles.shader.ShaderUpdater', @abConstructTShaderUpdater);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TShaderUpdater.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.shader.ShaderUpdater', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

