{
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
  
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
  
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
  
  Created By: Travis Berthelot 
   
}
// Generated Code Do Not Modify
// package org.allbinary.graphics
unit OpenGLBitmapConfig;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOpenGLBitmapConfig = class(TObject)
  public
    bitmapConfig: TObject;
    procedure InitFields;
        constructor Create(bitmapConfig: TObject);
  end;

implementation

{AB:CODE}

procedure TOpenGLBitmapConfig.InitFields;
begin
  
end;
    

constructor TOpenGLBitmapConfig.Create(bitmapConfig: TObject);
begin
    inherited Create;
    InitFields;
        Self.bitmapConfig := TJava.Box(bitmapConfig);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLBitmapConfig, 'org.allbinary.graphics.OpenGLBitmapConfig', nil);
  TJava.ClinitRan;
  {AB:END}

end.

