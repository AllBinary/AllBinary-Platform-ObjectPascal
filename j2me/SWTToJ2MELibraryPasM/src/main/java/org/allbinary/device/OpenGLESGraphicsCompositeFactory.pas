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
unit OpenGLESGraphicsCompositeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OpenGLESGraphicsFactory;

type
  {AB:TYPES}
  TOpenGLESGraphicsCompositeFactory = class(TObject)
  public
    openGLESGraphicsFactory: TOpenGLESGraphicsFactory;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLESGraphicsCompositeFactory;
    class function abRead_instance: TOpenGLESGraphicsCompositeFactory; static;
    class property instance: TOpenGLESGraphicsCompositeFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TOpenGLESGraphicsCompositeFactory; static;
        procedure set_(openGLESGraphicsFactory_: TOpenGLESGraphicsFactory); virtual;
        function get: TOpenGLESGraphicsFactory; virtual;
  end;

implementation

{AB:CODE}

procedure TOpenGLESGraphicsCompositeFactory.InitFields;
begin
  Self.openGLESGraphicsFactory := TOpenGLESGraphicsFactory.Create();
end;
class procedure TOpenGLESGraphicsCompositeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLESGraphicsCompositeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLESGraphicsCompositeFactory.abRead_instance: TOpenGLESGraphicsCompositeFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLESGraphicsCompositeFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOpenGLESGraphicsCompositeFactory.getInstance: TOpenGLESGraphicsCompositeFactory;
begin
        Exit(TOpenGLESGraphicsCompositeFactory.instance);
end;
    

procedure TOpenGLESGraphicsCompositeFactory.set_(openGLESGraphicsFactory_: TOpenGLESGraphicsFactory);
begin
        Self.openGLESGraphicsFactory := openGLESGraphicsFactory_;
end;
    

function TOpenGLESGraphicsCompositeFactory.get: TOpenGLESGraphicsFactory;
begin
        Exit(Self.openGLESGraphicsFactory);
end;

function abConstructTOpenGLESGraphicsCompositeFactory: TObject;
begin
  Result := TOpenGLESGraphicsCompositeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESGraphicsCompositeFactory, 'org.allbinary.device.OpenGLESGraphicsCompositeFactory', @abConstructTOpenGLESGraphicsCompositeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLESGraphicsCompositeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.device.OpenGLESGraphicsCompositeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

