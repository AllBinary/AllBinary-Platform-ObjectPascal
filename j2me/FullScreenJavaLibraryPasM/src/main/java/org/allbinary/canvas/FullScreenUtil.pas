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
unit FullScreenUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Canvas, CommandListener;

type
  {AB:TYPES}
  TFullScreenUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TFullScreenUtil;
    class function abRead_instance: TFullScreenUtil; static;
    class property instance: TFullScreenUtil read abRead_instance;
    constructor Create;
        class function getInstance: TFullScreenUtil; static;
        procedure initOnRun(fullScreenInterface: TCanvas; commandListener_: ICommandListener);
        procedure init(fullScreenInterface: TCanvas);
        function isScreenChange(isFullScreen: Boolean): Boolean;
        function isScreenChangeCanvas(fullScreenInterface: TCanvas): Boolean;
  end;

implementation
uses
  RunnableCanvas, Features, MainFeatureFactory;


{AB:CODE}
class procedure TFullScreenUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TFullScreenUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TFullScreenUtil.abRead_instance: TFullScreenUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TFullScreenUtil.Create;
begin
  inherited Create;
end;
    

class function TFullScreenUtil.getInstance: TFullScreenUtil;
begin
        Exit(TFullScreenUtil.instance);
end;
    

// throws Exception
procedure TFullScreenUtil.initOnRun(fullScreenInterface: TCanvas; commandListener_: ICommandListener);
begin
        (TRunnableCanvas(TJava.ToObject(fullScreenInterface))).waitOnNotify(0);
        if (commandListener_) <> (nil) then begin
            Self.init(fullScreenInterface);
        end;
end;
    

procedure TFullScreenUtil.init(fullScreenInterface: TCanvas);
var
  mainFeatureFactory_: TMainFeatureFactory;
  features_: TFeatures;
begin
        mainFeatureFactory_ := TMainFeatureFactory.getInstance();
        features_ := TFeatures.getInstance();
        if features_.isFeature(mainFeatureFactory_.FULL_SCREEN) then begin
            fullScreenInterface.setFullScreenMode(True);
        end else begin
            fullScreenInterface.setFullScreenMode(False);
        end;
end;
    

function TFullScreenUtil.isScreenChange(isFullScreen: Boolean): Boolean;
var
  mainFeatureFactory_: TMainFeatureFactory;
  features_: TFeatures;
begin
        mainFeatureFactory_ := TMainFeatureFactory.getInstance();
        features_ := TFeatures.getInstance();
        if (features_.isFeature(mainFeatureFactory_.FULL_SCREEN)) <> (isFullScreen) then begin
            Exit(True);
        end;
        Exit(False);
end;
    

function TFullScreenUtil.isScreenChangeCanvas(fullScreenInterface: TCanvas): Boolean;
begin
        Exit(Self.isScreenChange(fullScreenInterface.isFullScreenMode()));
end;

function abConstructTFullScreenUtil: TObject;
begin
  Result := TFullScreenUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFullScreenUtil, 'org.allbinary.canvas.FullScreenUtil', @abConstructTFullScreenUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TFullScreenUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.canvas.FullScreenUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

