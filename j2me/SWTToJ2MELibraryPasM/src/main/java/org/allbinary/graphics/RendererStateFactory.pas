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
// package org.allbinary.graphics
unit RendererStateFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TRendererStateFactory = class(TObject)
  public
    loaded: Boolean;
    surfaceChanged: Boolean;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRendererStateFactory;
    class function abRead_instance: TRendererStateFactory; static;
    class property instance: TRendererStateFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TRendererStateFactory; static;
        procedure setLoaded(loaded: Boolean); virtual;
        function isLoaded: Boolean; virtual;
        procedure setSurfaceChanged(initialized: Boolean); virtual;
        function isSurfaceChanged: Boolean; virtual;
  end;

implementation

{AB:CODE}

procedure TRendererStateFactory.InitFields;
begin
  Self.loaded := False;
  Self.surfaceChanged := False;
end;
class procedure TRendererStateFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRendererStateFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRendererStateFactory.abRead_instance: TRendererStateFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TRendererStateFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TRendererStateFactory.getInstance: TRendererStateFactory;
begin
        Exit(TRendererStateFactory.instance);
end;
    

procedure TRendererStateFactory.setLoaded(loaded: Boolean);
begin
        Self.loaded := loaded;
end;
    

function TRendererStateFactory.isLoaded: Boolean;
begin
        Exit(Self.loaded);
end;
    

procedure TRendererStateFactory.setSurfaceChanged(initialized: Boolean);
begin
        Self.surfaceChanged := initialized;
end;
    

function TRendererStateFactory.isSurfaceChanged: Boolean;
begin
        Exit(Self.surfaceChanged);
end;

function abConstructTRendererStateFactory: TObject;
begin
  Result := TRendererStateFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRendererStateFactory, 'org.allbinary.graphics.RendererStateFactory', @abConstructTRendererStateFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRendererStateFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.RendererStateFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

