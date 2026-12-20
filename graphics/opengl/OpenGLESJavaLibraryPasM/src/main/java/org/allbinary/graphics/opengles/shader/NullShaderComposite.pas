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
unit NullShaderComposite;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, OpenGLProcessor, ShaderComposite, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, Shader;

type
  {AB:TYPES}
  TNullShaderComposite = class; {AB:FORWARD}
  TNullShaderComposite_Anon_instance_1 = class; {AB:FORWARD}
  TNullShaderComposite = class(TShaderComposite)
  public
    class var instance: TNullShaderComposite;
        class function getInstance: TShaderComposite; static;
        constructor Create(requiresOpenGLVersion: string; shaderArray: TArray<TShader>; compositeShaderUpdater_: TCompositeShaderUpdater; shaderInitializer_: TShaderInitializer; modelViewProjection_: TModelViewProjection; colorOpenGLProcessor: TOpenGLProcessor; vertexOpenGLProcessor: TOpenGLProcessor; disableProgramShaderOpenGLProcessor: TOpenGLProcessor);
  end;
  TNullShaderComposite_Anon_instance_1 = class(TNullShaderComposite)
  public
        constructor Create(jarg0: string; jarg1: TArray<TShader>; jarg2: TCompositeShaderUpdater; jarg3: TShaderInitializer; jarg4: TModelViewProjection; jarg5: TOpenGLProcessor; jarg6: TOpenGLProcessor; jarg7: TOpenGLProcessor);
        procedure init(gl: IGL10); override;
  end;

implementation
uses
  NullOpenGLProcessorFactory, OpenGLCapabilities;


{AB:CODE}
    

    constructor TNullShaderComposite_Anon_instance_1.Create(jarg0: string; jarg1: TArray<TShader>; jarg2: TCompositeShaderUpdater; jarg3: TShaderInitializer; jarg4: TModelViewProjection; jarg5: TOpenGLProcessor; jarg6: TOpenGLProcessor; jarg7: TOpenGLProcessor);
begin
            inherited Create(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7);
end;
    

    procedure TNullShaderComposite_Anon_instance_1.init(gl: IGL10);
begin
end;
    

class function TNullShaderComposite.getInstance: TShaderComposite;
begin
        Exit(TNullShaderComposite.instance);
end;
    

constructor TNullShaderComposite.Create(requiresOpenGLVersion: string; shaderArray: TArray<TShader>; compositeShaderUpdater_: TCompositeShaderUpdater; shaderInitializer_: TShaderInitializer; modelViewProjection_: TModelViewProjection; colorOpenGLProcessor: TOpenGLProcessor; vertexOpenGLProcessor: TOpenGLProcessor; disableProgramShaderOpenGLProcessor: TOpenGLProcessor);
begin
        inherited Create(requiresOpenGLVersion, shaderArray, compositeShaderUpdater_, shaderInitializer_, modelViewProjection_, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor);
        Self.useProgramShaderOpenGLProcessor := TNullOpenGLProcessorFactory.getInstance();
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullShaderComposite, 'org.allbinary.graphics.opengles.shader.NullShaderComposite', nil);
  try
  TNullShaderComposite.instance := TNullShaderComposite_Anon_instance_1.Create(TOpenGLCapabilities.getInstance().VERSION_2_0, TArray<TShader>.Create(TShader.Create(), TShader.Create()), TCompositeShaderUpdater.getInstance(), TShaderInitializer.getInstance(), TModelViewProjection.getInstance(), TNullOpenGLProcessorFactory.getInstance(), TNullOpenGLProcessorFactory.getInstance(), TNullOpenGLProcessorFactory.getInstance());
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.shader.NullShaderComposite', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

