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
unit CompositeShaderUpdater;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, EGLConfig, GL10, CommonSeps, ShaderStrings, ShaderUpdater;

type
  {AB:TYPES}
  TCompositeShaderUpdater = class(TShaderUpdater)
  public
    commonSeps: TCommonSeps;
    shaderStrings: TShaderStrings;
    uniformBlockHandleArray: TArray<Integer>;
    uniformBlockArray: TArray<string>;
    uniformHandleArray: TArray<Integer>;
    uniformArray: TArray<string>;
    attributeHandleArray: TArray<Integer>;
    attributeArray: TArray<string>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TCompositeShaderUpdater;
    class function abRead_instanceC: TCompositeShaderUpdater; static;
    class property instanceC: TCompositeShaderUpdater read abRead_instanceC;
    procedure InitFields;
        class function getInstance: TCompositeShaderUpdater; static;
        constructor Create(uniformBlockArray: TArray<string>; uniformArray: TArray<string>; attributeArray: TArray<string>; attributeHandleArray: TArray<Integer>);
        procedure onSurfaceCreated(gl: IGL10; eglConfig_: TEGLConfig; programHandle: Integer); overload; virtual;
        procedure onSurfaceDestroyed(gl: IGL10); virtual;
  end;

implementation
uses
  NullUtil, StringUtil;


{AB:CODE}

procedure TCompositeShaderUpdater.InitFields;
begin
  Self.commonSeps := TCommonSeps.getInstance();
  Self.shaderStrings := TShaderStrings.getInstance();
  
  
  
  
  
  
end;
class procedure TCompositeShaderUpdater.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TCompositeShaderUpdater.Create(TStringUtil.getInstance().getArrayInstance(), TStringUtil.getInstance().getArrayInstance(), TStringUtil.getInstance().getArrayInstance(), TNullUtil.getInstance().NULL_INT_ARRAY);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCompositeShaderUpdater.abRead_instanceC: TCompositeShaderUpdater;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;

    

class function TCompositeShaderUpdater.getInstance: TCompositeShaderUpdater;
begin
        Exit(TCompositeShaderUpdater.instanceC);
end;
    

constructor TCompositeShaderUpdater.Create(uniformBlockArray: TArray<string>; uniformArray: TArray<string>; attributeArray: TArray<string>; attributeHandleArray: TArray<Integer>);
begin
    inherited Create;
    InitFields;
        Self.uniformBlockArray := uniformBlockArray;
        Self.uniformBlockHandleArray := TJava.NewArray<Integer>(System.Length(Self.uniformBlockArray));
        Self.uniformArray := uniformArray;
        Self.uniformHandleArray := TJava.NewArray<Integer>(System.Length(Self.uniformArray));
        Self.attributeArray := attributeArray;
        Self.attributeHandleArray := attributeHandleArray;
end;
    

procedure TCompositeShaderUpdater.onSurfaceCreated(gl: IGL10; eglConfig_: TEGLConfig; programHandle: Integer);
begin
end;
    

procedure TCompositeShaderUpdater.onSurfaceDestroyed(gl: IGL10);
begin
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCompositeShaderUpdater, 'org.allbinary.graphics.opengles.shader.CompositeShaderUpdater', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCompositeShaderUpdater.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.shader.CompositeShaderUpdater', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

