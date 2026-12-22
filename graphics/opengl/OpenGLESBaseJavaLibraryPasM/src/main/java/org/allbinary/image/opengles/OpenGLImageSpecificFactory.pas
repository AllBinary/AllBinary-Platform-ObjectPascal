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
// package org.allbinary.image.opengles
unit OpenGLImageSpecificFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLImageFactory;

type
  {AB:TYPES}
  TOpenGLImageSpecificFactory = class(TObject)
  public
    imageFactory: TOpenGLImageFactory;
    updating: Boolean;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLImageSpecificFactory;
    class function abRead_instance: TOpenGLImageSpecificFactory; static;
    class property instance: TOpenGLImageSpecificFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TOpenGLImageSpecificFactory; static;
        procedure setImageFactory(imageFactory: TOpenGLImageFactory); virtual;
        function getImageFactory: TOpenGLImageFactory; virtual;
  end;

implementation
uses
  PreLogUtil, StringMaker, StringUtil;


{AB:CODE}

procedure TOpenGLImageSpecificFactory.InitFields;
begin
  Self.imageFactory := TOpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY;
  Self.updating := False;
end;
class procedure TOpenGLImageSpecificFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLImageSpecificFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLImageSpecificFactory.abRead_instance: TOpenGLImageSpecificFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLImageSpecificFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOpenGLImageSpecificFactory.getInstance: TOpenGLImageSpecificFactory;
begin
        Exit(TOpenGLImageSpecificFactory.instance);
end;
    

procedure TOpenGLImageSpecificFactory.setImageFactory(imageFactory: TOpenGLImageFactory);
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Self.imageFactory := imageFactory;
        TPreLogUtil.put(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('Selected Image Factory: ').append(TStringUtil.getInstance().toString(Self.imageFactory)).toString(), TJava.Box(Self), 'setImageFactory');
    finally
        abT1.Free;
    end;
end;
    

function TOpenGLImageSpecificFactory.getImageFactory: TOpenGLImageFactory;
begin
        Exit(Self.imageFactory);
end;

function abConstructTOpenGLImageSpecificFactory: TObject;
begin
  Result := TOpenGLImageSpecificFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLImageSpecificFactory, 'org.allbinary.image.opengles.OpenGLImageSpecificFactory', @abConstructTOpenGLImageSpecificFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLImageSpecificFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.opengles.OpenGLImageSpecificFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

