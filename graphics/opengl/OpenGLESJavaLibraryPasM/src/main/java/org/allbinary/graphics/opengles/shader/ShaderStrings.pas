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
unit ShaderStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TShaderStrings = class(TObject)
  public
    NO_PROGRAM_HANDLE: string;
    UNIFORM_BLOCK_HANDLE: string;
    UNIFORM_HANDLE: string;
    UNIFORM_ATTRIBUTE_HANDLE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TShaderStrings;
    class function abRead_instance: TShaderStrings; static;
    class property instance: TShaderStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TShaderStrings; static;
  end;

implementation

{AB:CODE}

procedure TShaderStrings.InitFields;
begin
  Self.NO_PROGRAM_HANDLE := 'No program handle';
  Self.UNIFORM_BLOCK_HANDLE := 'Uniform Block Handle: ';
  Self.UNIFORM_HANDLE := 'Uniform Handle: ';
  Self.UNIFORM_ATTRIBUTE_HANDLE := 'Uniform Attribute Handle: ';
end;
class procedure TShaderStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TShaderStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TShaderStrings.abRead_instance: TShaderStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TShaderStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TShaderStrings.getInstance: TShaderStrings;
begin
        Exit(TShaderStrings.instance);
end;

function abConstructTShaderStrings: TObject;
begin
  Result := TShaderStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TShaderStrings, 'org.allbinary.graphics.opengles.shader.ShaderStrings', @abConstructTShaderStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TShaderStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.shader.ShaderStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

