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
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLVUtil;
    class function abRead_instance: TOpenGLVUtil; static;
    class property instance: TOpenGLVUtil read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLVUtil; static;
  end;

implementation

{AB:CODE}
class procedure TOpenGLVUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLVUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLVUtil.abRead_instance: TOpenGLVUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLVUtil.Create;
begin
  inherited Create;
end;
    

class function TOpenGLVUtil.getInstance: TOpenGLVUtil;
begin
        Exit(TOpenGLVUtil.instance);
end;

function abConstructTOpenGLVUtil: TObject;
begin
  Result := TOpenGLVUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLVUtil, 'org.allbinary.graphics.opengles.OpenGLVUtil', @abConstructTOpenGLVUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLVUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.OpenGLVUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

