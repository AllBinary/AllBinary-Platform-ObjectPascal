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
    class var instance: TOpenGLESImageDraw;
    constructor Create;
        class function getInstance: TOpenGLESImageDraw; static;
        procedure drawRegion(gl: IGL10; viewHeight: Integer; x_src: Single; y_src: Single; width: Single; height: Single; x: Integer; y: Integer; z: Integer); virtual;
        procedure draw(gl: IGL10; x: Integer; y: Integer; z: Integer); virtual;
  end;

implementation

{AB:CODE}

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

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLESImageDraw.instance := TOpenGLESImageDraw.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLESImageDraw', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

