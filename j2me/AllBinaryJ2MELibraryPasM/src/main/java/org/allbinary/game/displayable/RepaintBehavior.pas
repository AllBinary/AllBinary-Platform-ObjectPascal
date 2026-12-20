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
// package org.allbinary.game.displayable
unit RepaintBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Canvas, LogUtil;

type
  {AB:TYPES}
  TRepaintBehavior = class(TObject)
  public
    logUtil: TLogUtil;
    NAME: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRepaintBehavior;
    class function abRead_instance: TRepaintBehavior; static;
    class property instance: TRepaintBehavior read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TRepaintBehavior; static;
        procedure repaint(canvas_: TCanvas); virtual;
        procedure onChangeRepaint(canvas_: TCanvas); virtual;
  end;

implementation
uses
  RepaintRunnable, Features, DisplayInfoSingleton, OpenGLFeatureFactory, CommonStrings, NullRunnable;


{AB:CODE}

procedure TRepaintBehavior.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.NAME := 'RepaintBehavior';
end;
class procedure TRepaintBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRepaintBehavior.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRepaintBehavior.abRead_instance: TRepaintBehavior;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TRepaintBehavior.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TRepaintBehavior.getInstance: TRepaintBehavior;
begin
        Exit(TRepaintBehavior.instance);
end;
    

procedure TRepaintBehavior.repaint(canvas_: TCanvas);
begin
end;
    

procedure TRepaintBehavior.onChangeRepaint(canvas_: TCanvas);
var
  features_: TFeatures;
  openGLFeatureFactory_: TOpenGLFeatureFactory;
  thread: TThread;
begin
        features_ := TFeatures.getInstance();
        openGLFeatureFactory_ := TOpenGLFeatureFactory.getInstance();
        if features_.isFeature(openGLFeatureFactory_.OPENGL) then begin
            TDisplayInfoSingleton.getInstance().process();
        end else begin
            thread := TThread.CreateTargetName(TRepaintRunnable.Create(canvas_), Self.NAME);
            thread.start();
        end;
end;

function abConstructTRepaintBehavior: TObject;
begin
  Result := TRepaintBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRepaintBehavior, 'org.allbinary.game.displayable.RepaintBehavior', @abConstructTRepaintBehavior);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRepaintBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.RepaintBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

