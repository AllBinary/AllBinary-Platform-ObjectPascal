{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.image.opengles
unit ModifierOpenGLESImageProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLESImageProcessor;

type
  {AB:TYPES}
  TModifierOpenGLESImageProcessor = class(TOpenGLESImageProcessor)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TModifierOpenGLESImageProcessor;
    class function abRead_instanceC: TModifierOpenGLESImageProcessor; static;
    class property instanceC: TModifierOpenGLESImageProcessor read abRead_instanceC;
    constructor Create;
        class function getInstance: TModifierOpenGLESImageProcessor; static;
  end;

implementation

{AB:CODE}
class procedure TModifierOpenGLESImageProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TModifierOpenGLESImageProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TModifierOpenGLESImageProcessor.abRead_instanceC: TModifierOpenGLESImageProcessor;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TModifierOpenGLESImageProcessor.Create;
begin
  inherited Create;
end;
    

class function TModifierOpenGLESImageProcessor.getInstance: TModifierOpenGLESImageProcessor;
begin
        Exit(TModifierOpenGLESImageProcessor.instanceC);
end;

function abConstructTModifierOpenGLESImageProcessor: TObject;
begin
  Result := TModifierOpenGLESImageProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TModifierOpenGLESImageProcessor, 'org.allbinary.image.opengles.ModifierOpenGLESImageProcessor', @abConstructTModifierOpenGLESImageProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TModifierOpenGLESImageProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.ModifierOpenGLESImageProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

