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
unit ShaderManagerFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ShaderManager;

type
  {AB:TYPES}
  TShaderManagerFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TShaderManagerFactory;
    class function abRead_instance: TShaderManagerFactory; static;
    class property instance: TShaderManagerFactory read abRead_instance;
    constructor Create;
        class function getInstance: TShaderManagerFactory; static;
        function create_: TShaderManager; virtual;
  end;

implementation

{AB:CODE}
class procedure TShaderManagerFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TShaderManagerFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TShaderManagerFactory.abRead_instance: TShaderManagerFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TShaderManagerFactory.Create;
begin
  inherited Create;
end;
    

class function TShaderManagerFactory.getInstance: TShaderManagerFactory;
begin
        Exit(TShaderManagerFactory.instance);
end;
    

function TShaderManagerFactory.create_: TShaderManager;
begin
        Exit(TShaderManager.getInstance());
end;

function abConstructTShaderManagerFactory: TObject;
begin
  Result := TShaderManagerFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TShaderManagerFactory, 'org.allbinary.graphics.opengles.shader.ShaderManagerFactory', @abConstructTShaderManagerFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TShaderManagerFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.shader.ShaderManagerFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

