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
// package org.allbinary.image.opengles
unit OpenGLESImageTranslate;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, OpenGLESImage;

type
  {AB:TYPES}
  TOpenGLESImageTranslate = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLESImageTranslate;
    class function abRead_instance: TOpenGLESImageTranslate; static;
    class property instance: TOpenGLESImageTranslate read abRead_instance;
    constructor Create;
        class function getInstance: TOpenGLESImageTranslate; static;
        procedure translate(gl: IGL10; openGLESImage_: TOpenGLESImage; x: Single; y: Single); virtual;
        procedure translate2(gl: IGL10; openGLESImage_: TOpenGLESImage); virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLESImageTranslate.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLESImageTranslate.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLESImageTranslate.abRead_instance: TOpenGLESImageTranslate;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLESImageTranslate.Create;
begin
  inherited Create;
end;
    

class function TOpenGLESImageTranslate.getInstance: TOpenGLESImageTranslate;
begin
        Exit(TOpenGLESImageTranslate.instance);
end;
    

procedure TOpenGLESImageTranslate.translate(gl: IGL10; openGLESImage_: TOpenGLESImage; x: Single; y: Single);
begin
end;
    

procedure TOpenGLESImageTranslate.translate2(gl: IGL10; openGLESImage_: TOpenGLESImage);
begin
end;

function abConstructTOpenGLESImageTranslate: TObject;
begin
  Result := TOpenGLESImageTranslate.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESImageTranslate, 'org.allbinary.image.opengles.OpenGLESImageTranslate', @abConstructTOpenGLESImageTranslate);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLESImageTranslate.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLESImageTranslate', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

