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
// package org.allbinary.graphics.opengles
unit OrthogonalLightingOpenGLProcessorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLProcessor;

type
  {AB:TYPES}
  TOrthogonalLightingOpenGLProcessorFactory = class(TObject)
  public
    sceneLightingOrthogonalModeOpenGLProcessor: TOpenGLProcessor;
    sceneLightsOrthogonalModeOpenGLProcessor: TOpenGLProcessor;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOrthogonalLightingOpenGLProcessorFactory;
    class function abRead_instance: TOrthogonalLightingOpenGLProcessorFactory; static;
    class property instance: TOrthogonalLightingOpenGLProcessorFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TOrthogonalLightingOpenGLProcessorFactory; static;
  end;

implementation
uses
  NullOpenGLProcessorFactory;


{AB:CODE}

procedure TOrthogonalLightingOpenGLProcessorFactory.InitFields;
begin
  Self.sceneLightingOrthogonalModeOpenGLProcessor := TNullOpenGLProcessorFactory.getInstance();
  Self.sceneLightsOrthogonalModeOpenGLProcessor := TNullOpenGLProcessorFactory.getInstance();
end;
class procedure TOrthogonalLightingOpenGLProcessorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOrthogonalLightingOpenGLProcessorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOrthogonalLightingOpenGLProcessorFactory.abRead_instance: TOrthogonalLightingOpenGLProcessorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOrthogonalLightingOpenGLProcessorFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOrthogonalLightingOpenGLProcessorFactory.getInstance: TOrthogonalLightingOpenGLProcessorFactory;
begin
        Exit(TOrthogonalLightingOpenGLProcessorFactory.instance);
end;

function abConstructTOrthogonalLightingOpenGLProcessorFactory: TObject;
begin
  Result := TOrthogonalLightingOpenGLProcessorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOrthogonalLightingOpenGLProcessorFactory, 'org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory', @abConstructTOrthogonalLightingOpenGLProcessorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOrthogonalLightingOpenGLProcessorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

