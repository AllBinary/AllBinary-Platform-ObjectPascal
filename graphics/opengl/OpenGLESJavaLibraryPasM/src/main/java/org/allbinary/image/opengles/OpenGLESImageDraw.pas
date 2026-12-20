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
unit OpenGLESImageDraw;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10;

type
  {AB:TYPES}
  TOpenGLESImageDraw = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLESImageDraw;
    class function abRead_instance: TOpenGLESImageDraw; static;
    class property instance: TOpenGLESImageDraw read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLESImageDraw; static;
        procedure drawRegion(gl: IGL10; viewHeight: Integer; x_src: Single; y_src: Single; width: Single; height: Single; x: Integer; y: Integer; z: Integer); virtual;
        procedure draw(gl: IGL10; x: Integer; y: Integer; z: Integer); virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLESImageDraw.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLESImageDraw.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLESImageDraw.abRead_instance: TOpenGLESImageDraw;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLESImageDraw.Create;
begin
  inherited Create;
end;
    

class function TOpenGLESImageDraw.getInstance: TOpenGLESImageDraw;
begin
        Exit(TOpenGLESImageDraw.instance);
end;
    

procedure TOpenGLESImageDraw.drawRegion(gl: IGL10; viewHeight: Integer; x_src: Single; y_src: Single; width: Single; height: Single; x: Integer; y: Integer; z: Integer);
begin
end;
    

procedure TOpenGLESImageDraw.draw(gl: IGL10; x: Integer; y: Integer; z: Integer);
begin
end;

function abConstructTOpenGLESImageDraw: TObject;
begin
  Result := TOpenGLESImageDraw.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESImageDraw, 'org.allbinary.image.opengles.OpenGLESImageDraw', @abConstructTOpenGLESImageDraw);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLESImageDraw.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLESImageDraw', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

