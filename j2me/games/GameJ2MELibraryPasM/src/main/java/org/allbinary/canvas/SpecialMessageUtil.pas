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
// package org.allbinary.canvas
unit SpecialMessageUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TSpecialMessageUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TSpecialMessageUtil;
    class function abRead_SINGLETON: TSpecialMessageUtil; static;
    class property SINGLETON: TSpecialMessageUtil read abRead_SINGLETON;
    constructor Create;
        class function getInstance: TSpecialMessageUtil; static;
        function get: string; virtual;
  end;

implementation
uses
  GameStatisticsFactory, Features, OpenGLFeatureFactory, StringMaker, CommonSeps, Memory;


{AB:CODE}
class procedure TSpecialMessageUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TSpecialMessageUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSpecialMessageUtil.abRead_SINGLETON: TSpecialMessageUtil;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TSpecialMessageUtil.Create;
begin
  inherited Create;
end;
    

class function TSpecialMessageUtil.getInstance: TSpecialMessageUtil;
begin
        Exit(TSpecialMessageUtil.SINGLETON);
end;
    

function TSpecialMessageUtil.get: string;
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(TMemory.getInfo());
        stringBuffer.append(TCommonSeps.getInstance().SPACE);
        stringBuffer.append(TGameStatisticsFactory.getInstance().toString());
        stringBuffer.append(TCommonSeps.getInstance().SPACE);
        stringBuffer.append(' Option: ');
        if TFeatures.getInstance().isDefault(TOpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT) then begin
            stringBuffer.append(TOpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT.getName());
        end else begin
            stringBuffer.append(TOpenGLFeatureFactory.getInstance().OPENGL_MINIMUM.getName());
        end;
        Exit(stringBuffer.toString());
    finally
        stringBuffer.Free;
    end;
end;

function abConstructTSpecialMessageUtil: TObject;
begin
  Result := TSpecialMessageUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSpecialMessageUtil, 'org.allbinary.canvas.SpecialMessageUtil', @abConstructTSpecialMessageUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSpecialMessageUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.canvas.SpecialMessageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

