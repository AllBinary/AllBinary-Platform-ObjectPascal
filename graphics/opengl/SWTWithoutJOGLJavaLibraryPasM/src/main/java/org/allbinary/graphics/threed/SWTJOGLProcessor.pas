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
// package org.allbinary.graphics.threed
unit SWTJOGLProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Font, MIDlet, GLHolder, RatioProcessor;

type
  {AB:TYPES}
  TSWTJOGLProcessor = class; {AB:FORWARD}
  TSWTJOGLProcessor_Anon_glHolder_1 = class; {AB:FORWARD}
  TSWTJOGLProcessor_Anon_glHolder_1 = class(TGLHolder)
  public
        constructor Create;
        procedure run(renderer: TObject); override;
  end;
  // SWTWithoutJOGL
  TSWTJOGLProcessor = class(TInterfacedObject, IRunnable)
  public
    glHolder: TGLHolder;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSWTJOGLProcessor;
    class function abRead_instance: TSWTJOGLProcessor; static;
    class property instance: TSWTJOGLProcessor read abRead_instance;
    procedure InitFields;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TSWTJOGLProcessor; static;
        procedure init(display: TObject; comp: TObject); virtual;
        function isHolderCreated: Boolean; virtual;
        procedure setRenderer(renderer: TObject); virtual;
        function isJOGL: Boolean; virtual;
        procedure createSurface; virtual;
        procedure onSurfaceCreated; virtual;
        procedure onSurfaceChangedForEvent(event: TObject); virtual;
        procedure onSurfaceChanged; virtual;
        procedure onSurfaceChangedWH(width: Integer; height: Integer); virtual;
        procedure addListener; virtual;
        procedure addListeners(midlet_: TMIDlet); virtual;
        procedure run; virtual;
        procedure clear; virtual;
        procedure setCustom(width: Integer; height: Integer; ratio: Single); virtual;
        procedure setRatioProcessor(ratioProcessor_: TRatioProcessor); virtual;
        function charWidth(font_: TFont; ch: WideChar): Integer; virtual;
        function charsWidth(font_: TFont; ch: TArray<WideChar>; offset: Integer; length: Integer): Integer; virtual;
        function stringWidth(font_: TFont; str: string): Integer; virtual;
        function substringWidth(font_: TFont; str: string; offset: Integer; len: Integer): Integer; virtual;
  end;

implementation

{AB:CODE}
    

    constructor TSWTJOGLProcessor_Anon_glHolder_1.Create;
begin
            inherited Create();
end;
    

    procedure TSWTJOGLProcessor_Anon_glHolder_1.run(renderer: TObject);
begin
end;

procedure TSWTJOGLProcessor.InitFields;
begin
  Self.glHolder := TSWTJOGLProcessor_Anon_glHolder_1.Create();
end;
class procedure TSWTJOGLProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSWTJOGLProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSWTJOGLProcessor.abRead_instance: TSWTJOGLProcessor;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TSWTJOGLProcessor.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TSWTJOGLProcessor.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TSWTJOGLProcessor.getInstance: TSWTJOGLProcessor;
begin
        Exit(TSWTJOGLProcessor.instance);
end;
    

procedure TSWTJOGLProcessor.init(display: TObject; comp: TObject);
begin
end;
    

function TSWTJOGLProcessor.isHolderCreated: Boolean;
begin
        Exit(Self.glHolder.isCreated);
end;
    

procedure TSWTJOGLProcessor.setRenderer(renderer: TObject);
begin
end;
    

function TSWTJOGLProcessor.isJOGL: Boolean;
begin
        Exit(False);
end;
    

procedure TSWTJOGLProcessor.createSurface;
begin
end;
    

procedure TSWTJOGLProcessor.onSurfaceCreated;
begin
end;
    

procedure TSWTJOGLProcessor.onSurfaceChangedForEvent(event: TObject);
begin
end;
    

procedure TSWTJOGLProcessor.onSurfaceChanged;
begin
end;
    

procedure TSWTJOGLProcessor.onSurfaceChangedWH(width: Integer; height: Integer);
begin
end;
    

procedure TSWTJOGLProcessor.addListener;
begin
end;
    

procedure TSWTJOGLProcessor.addListeners(midlet_: TMIDlet);
begin
end;
    

procedure TSWTJOGLProcessor.run;
begin
end;
    

procedure TSWTJOGLProcessor.clear;
begin
end;
    

procedure TSWTJOGLProcessor.setCustom(width: Integer; height: Integer; ratio: Single);
begin
end;
    

procedure TSWTJOGLProcessor.setRatioProcessor(ratioProcessor_: TRatioProcessor);
begin
end;
    

function TSWTJOGLProcessor.charWidth(font_: TFont; ch: WideChar): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TSWTJOGLProcessor.charsWidth(font_: TFont; ch: TArray<WideChar>; offset: Integer; length: Integer): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TSWTJOGLProcessor.stringWidth(font_: TFont; str: string): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TSWTJOGLProcessor.substringWidth(font_: TFont; str: string; offset: Integer; len: Integer): Integer;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTSWTJOGLProcessor: TObject;
begin
  Result := TSWTJOGLProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSWTJOGLProcessor, 'org.allbinary.graphics.threed.SWTJOGLProcessor', @abConstructTSWTJOGLProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSWTJOGLProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.threed.SWTJOGLProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

