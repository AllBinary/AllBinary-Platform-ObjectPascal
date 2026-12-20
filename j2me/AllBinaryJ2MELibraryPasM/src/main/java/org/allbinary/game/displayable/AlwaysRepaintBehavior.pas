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
unit AlwaysRepaintBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Canvas, RepaintBehavior;

type
  {AB:TYPES}
  TAlwaysRepaintBehavior = class(TRepaintBehavior)
  public
    NAME: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TAlwaysRepaintBehavior;
    class function abRead_instanceC: TAlwaysRepaintBehavior; static;
    class property instanceC: TAlwaysRepaintBehavior read abRead_instanceC;
    procedure InitFields;
    constructor Create;
        class function getInstance: TAlwaysRepaintBehavior; static;
        procedure repaint(canvas_: TCanvas); override;
        procedure onChangeRepaint(canvas_: TCanvas); override;
  end;

implementation
uses
  RepaintRunnable, Features, DisplayInfoSingleton, OpenGLFeatureFactory, LogUtil, CommonStrings, NullRunnable;


{AB:CODE}

procedure TAlwaysRepaintBehavior.InitFields;
begin
  Self.NAME := 'AlwaysRepaintBehavior';
end;
class procedure TAlwaysRepaintBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TAlwaysRepaintBehavior.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAlwaysRepaintBehavior.abRead_instanceC: TAlwaysRepaintBehavior;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TAlwaysRepaintBehavior.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TAlwaysRepaintBehavior.getInstance: TAlwaysRepaintBehavior;
begin
        Exit(TAlwaysRepaintBehavior.instanceC);
end;
    

procedure TAlwaysRepaintBehavior.repaint(canvas_: TCanvas);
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
    

procedure TAlwaysRepaintBehavior.onChangeRepaint(canvas_: TCanvas);
begin
end;

function abConstructTAlwaysRepaintBehavior: TObject;
begin
  Result := TAlwaysRepaintBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAlwaysRepaintBehavior, 'org.allbinary.game.displayable.AlwaysRepaintBehavior', @abConstructTAlwaysRepaintBehavior);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAlwaysRepaintBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.AlwaysRepaintBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

