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
unit ShaderInitializer;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, CommonStrings, Shader;

type
  {AB:TYPES}
  TShaderInitializer = class(TObject)
  public
    commonStrings: TCommonStrings;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TShaderInitializer;
    class function abRead_instance: TShaderInitializer; static;
    class property instance: TShaderInitializer read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TShaderInitializer; static;
        function init(gl: IGL10; shader: TArray<TShader>; attributeArray: TArray<string>): Integer; virtual;
  end;

implementation

{AB:CODE}

procedure TShaderInitializer.InitFields;
begin
  Self.commonStrings := TCommonStrings.getInstance();
end;
class procedure TShaderInitializer.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TShaderInitializer.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TShaderInitializer.abRead_instance: TShaderInitializer;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TShaderInitializer.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TShaderInitializer.getInstance: TShaderInitializer;
begin
        Exit(TShaderInitializer.instance);
end;
    

function TShaderInitializer.init(gl: IGL10; shader: TArray<TShader>; attributeArray: TArray<string>): Integer;
begin
        Exit(-1);
end;

function abConstructTShaderInitializer: TObject;
begin
  Result := TShaderInitializer.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TShaderInitializer, 'org.allbinary.graphics.opengles.shader.ShaderInitializer', @abConstructTShaderInitializer);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TShaderInitializer.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.shader.ShaderInitializer', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

