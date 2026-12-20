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
unit OpenGLESImageExclusionUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, BasicArrayList;

type
  {AB:TYPES}
  TOpenGLESImageExclusionUtil = class(TObject)
  public
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLESImageExclusionUtil;
    class function abRead_instance: TOpenGLESImageExclusionUtil; static;
    class property instance: TOpenGLESImageExclusionUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TOpenGLESImageExclusionUtil; static;
        function isCustomScaling(image_: TImage): Boolean; virtual;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TOpenGLESImageExclusionUtil.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
end;
class procedure TOpenGLESImageExclusionUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLESImageExclusionUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLESImageExclusionUtil.abRead_instance: TOpenGLESImageExclusionUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLESImageExclusionUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOpenGLESImageExclusionUtil.getInstance: TOpenGLESImageExclusionUtil;
begin
        Exit(TOpenGLESImageExclusionUtil.instance);
end;
    

function TOpenGLESImageExclusionUtil.isCustomScaling(image_: TImage): Boolean;
begin
        Exit(False);
end;

function abConstructTOpenGLESImageExclusionUtil: TObject;
begin
  Result := TOpenGLESImageExclusionUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESImageExclusionUtil, 'org.allbinary.image.opengles.OpenGLESImageExclusionUtil', @abConstructTOpenGLESImageExclusionUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLESImageExclusionUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLESImageExclusionUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

