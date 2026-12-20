{

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
unit OpenGLCapabilities;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOpenGLCapabilities = class(TObject)
  public
    CUSTOM_GL_SURFACE_VIEW: Boolean;
    VERSION_1_0: string;
    VERSION_1_1: string;
    VERSION_2_0: string;
    VERSION_3_0: string;
    VERSION_3_1: string;
    VERSION_3_2: string;
    VERSION_HIGHER_THAN_EXISTS: string;
    glVersion: string;
    shaderVersion: Integer;
    glInstanceVersion: string;
    maxTextureSize: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLCapabilities;
    class function abRead_instance: TOpenGLCapabilities; static;
    class property instance: TOpenGLCapabilities read abRead_instance;
    procedure InitFields;
        class function getInstance: TOpenGLCapabilities; static;
        constructor Create;
        function isInitialized: Boolean; virtual;
        procedure initCapabilities(gl: TObject); virtual;
        function isGlExtensionDrawTexture: Boolean; virtual;
        function getGlVersion: string; virtual;
        function isVertexBufferObjectSupport: Boolean; virtual;
        function isTextureSizeValid(widthAndHeight: Integer): Boolean; virtual;
  end;

implementation
uses
  StringUtil;


{AB:CODE}

procedure TOpenGLCapabilities.InitFields;
begin
  Self.CUSTOM_GL_SURFACE_VIEW := True;
  Self.VERSION_1_0 := '1.0';
  Self.VERSION_1_1 := '1.1';
  Self.VERSION_2_0 := '2.0';
  Self.VERSION_3_0 := '3.0';
  Self.VERSION_3_1 := '3.1';
  Self.VERSION_3_2 := '3.2';
  Self.VERSION_HIGHER_THAN_EXISTS := '999.999';
  Self.glVersion := TStringUtil.getInstance().EMPTY_STRING;
  Self.shaderVersion := 0;
  Self.glInstanceVersion := TStringUtil.getInstance().EMPTY_STRING;
  Self.maxTextureSize := 64;
end;
class procedure TOpenGLCapabilities.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLCapabilities.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLCapabilities.abRead_instance: TOpenGLCapabilities;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TOpenGLCapabilities.getInstance: TOpenGLCapabilities;
begin
        Exit(TOpenGLCapabilities.instance);
end;
    

constructor TOpenGLCapabilities.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TOpenGLCapabilities.isInitialized: Boolean;
begin
        Exit(True);
end;
    

procedure TOpenGLCapabilities.initCapabilities(gl: TObject);
begin
end;
    

function TOpenGLCapabilities.isGlExtensionDrawTexture: Boolean;
begin
        Exit(False);
end;
    

function TOpenGLCapabilities.getGlVersion: string;
begin
        Exit(Self.glVersion);
end;
    

function TOpenGLCapabilities.isVertexBufferObjectSupport: Boolean;
begin
        Exit(False);
end;
    

function TOpenGLCapabilities.isTextureSizeValid(widthAndHeight: Integer): Boolean;
begin
        Exit(True);
end;

function abConstructTOpenGLCapabilities: TObject;
begin
  Result := TOpenGLCapabilities.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLCapabilities, 'org.allbinary.graphics.opengles.OpenGLCapabilities', @abConstructTOpenGLCapabilities);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLCapabilities.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.OpenGLCapabilities', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

