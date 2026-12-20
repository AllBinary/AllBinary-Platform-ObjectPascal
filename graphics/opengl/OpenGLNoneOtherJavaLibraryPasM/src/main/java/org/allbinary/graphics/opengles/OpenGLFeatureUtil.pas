{

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
unit OpenGLFeatureUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOpenGLFeatureUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLFeatureUtil;
    class function abRead_instance: TOpenGLFeatureUtil; static;
    class property instance: TOpenGLFeatureUtil read abRead_instance;
        class function getInstance: TOpenGLFeatureUtil; static;
        constructor Create;
        function isAnyThreed: Boolean; virtual;
  end;

implementation

{AB:CODE}
class procedure TOpenGLFeatureUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLFeatureUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLFeatureUtil.abRead_instance: TOpenGLFeatureUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TOpenGLFeatureUtil.getInstance: TOpenGLFeatureUtil;
begin
        Exit(TOpenGLFeatureUtil.instance);
end;
    

constructor TOpenGLFeatureUtil.Create;
begin
    inherited Create;
end;
    

function TOpenGLFeatureUtil.isAnyThreed: Boolean;
begin
        Exit(False);
end;

function abConstructTOpenGLFeatureUtil: TObject;
begin
  Result := TOpenGLFeatureUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLFeatureUtil, 'org.allbinary.graphics.opengles.OpenGLFeatureUtil', @abConstructTOpenGLFeatureUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLFeatureUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.OpenGLFeatureUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

