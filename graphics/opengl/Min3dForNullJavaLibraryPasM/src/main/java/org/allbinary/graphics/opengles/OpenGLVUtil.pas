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
unit OpenGLVUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLVUtilBase;

type
  {AB:TYPES}
  TOpenGLVUtil = class(TOpenGLVUtilBase)
  public
    class var instance: TOpenGLVUtil;
    constructor Create;
        class function getInstance: TOpenGLVUtil; static;
  end;

implementation

{AB:CODE}

constructor TOpenGLVUtil.Create;
begin
  inherited Create;
end;
    

class function TOpenGLVUtil.getInstance: TOpenGLVUtil;
begin
        Exit(TOpenGLVUtil.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLVUtil.instance := TOpenGLVUtil.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.OpenGLVUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

