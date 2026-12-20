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
// package org.allbinary.device
unit OpenGLESGraphicsFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLESGraphics;

type
  {AB:TYPES}
  TOpenGLESGraphicsFactory = class(TObject)
  public
    constructor Create;
        function getOpenGLESGraphicsInstance: TOpenGLESGraphics; virtual;
  end;

implementation

{AB:CODE}

constructor TOpenGLESGraphicsFactory.Create;
begin
  inherited Create;
end;
    

function TOpenGLESGraphicsFactory.getOpenGLESGraphicsInstance: TOpenGLESGraphics;
begin
        Exit(nil);
end;

function abConstructTOpenGLESGraphicsFactory: TObject;
begin
  Result := TOpenGLESGraphicsFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESGraphicsFactory, 'org.allbinary.device.OpenGLESGraphicsFactory', @abConstructTOpenGLESGraphicsFactory);
  TJava.ClinitRan;
  {AB:END}

end.

