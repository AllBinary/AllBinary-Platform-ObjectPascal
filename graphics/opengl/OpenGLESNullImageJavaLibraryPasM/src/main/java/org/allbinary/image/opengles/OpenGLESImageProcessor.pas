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
unit OpenGLESImageProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10;

type
  {AB:TYPES}
  TOpenGLESImageProcessor = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLESImageProcessor;
    class function abRead_instance: TOpenGLESImageProcessor; static;
    class property instance: TOpenGLESImageProcessor read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLESImageProcessor; static;
        procedure translate(gl: IGL10; translateX: Single; translateY: Single); virtual;
        procedure rotate(gl: IGL10; angle: Single); virtual;
        procedure scale(gl: IGL10; scaleX: Single; scaleY: Single); virtual;
        procedure colorMask(gl: IGL10; red: Single; green: Single; blue: Single; alpha: Single); virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLESImageProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLESImageProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLESImageProcessor.abRead_instance: TOpenGLESImageProcessor;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLESImageProcessor.Create;
begin
  inherited Create;
end;
    

class function TOpenGLESImageProcessor.getInstance: TOpenGLESImageProcessor;
begin
        Exit(TOpenGLESImageProcessor.instance);
end;
    

procedure TOpenGLESImageProcessor.translate(gl: IGL10; translateX: Single; translateY: Single);
begin
end;
    

procedure TOpenGLESImageProcessor.rotate(gl: IGL10; angle: Single);
begin
end;
    

procedure TOpenGLESImageProcessor.scale(gl: IGL10; scaleX: Single; scaleY: Single);
begin
end;
    

procedure TOpenGLESImageProcessor.colorMask(gl: IGL10; red: Single; green: Single; blue: Single; alpha: Single);
begin
end;

function abConstructTOpenGLESImageProcessor: TObject;
begin
  Result := TOpenGLESImageProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESImageProcessor, 'org.allbinary.image.opengles.OpenGLESImageProcessor', @abConstructTOpenGLESImageProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLESImageProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLESImageProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

