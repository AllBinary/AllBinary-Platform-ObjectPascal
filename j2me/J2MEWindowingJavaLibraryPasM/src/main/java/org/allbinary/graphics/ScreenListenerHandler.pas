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
// package org.allbinary.graphics
unit ScreenListenerHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ScreenListenerInterface;

type
  {AB:TYPES}
  TScreenListenerHandler = class(TObject)
  public
    screenListenerInterface: IScreenListenerInterface;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TScreenListenerHandler;
    class function abRead_instance: TScreenListenerHandler; static;
    class property instance: TScreenListenerHandler read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TScreenListenerHandler; static;
        procedure setListener(screenListenerInterface_: IScreenListenerInterface); virtual;
        procedure fireWithState(isFullScreen: Boolean); virtual;
        procedure fire; virtual;
  end;

implementation
uses
  ScreenEmptyListener;


{AB:CODE}

procedure TScreenListenerHandler.InitFields;
begin
  Self.screenListenerInterface := TScreenEmptyListener.Create();
end;
class procedure TScreenListenerHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TScreenListenerHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TScreenListenerHandler.abRead_instance: TScreenListenerHandler;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TScreenListenerHandler.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TScreenListenerHandler.getInstance: TScreenListenerHandler;
begin
        Exit(TScreenListenerHandler.instance);
end;
    

procedure TScreenListenerHandler.setListener(screenListenerInterface_: IScreenListenerInterface);
begin
        Self.screenListenerInterface := screenListenerInterface_;
end;
    

procedure TScreenListenerHandler.fireWithState(isFullScreen: Boolean);
begin
        Self.screenListenerInterface.onFullScreen(isFullScreen);
end;
    

procedure TScreenListenerHandler.fire;
begin
        Self.screenListenerInterface.onFullScreenDisplay();
end;

function abConstructTScreenListenerHandler: TObject;
begin
  Result := TScreenListenerHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScreenListenerHandler, 'org.allbinary.graphics.ScreenListenerHandler', @abConstructTScreenListenerHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TScreenListenerHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.ScreenListenerHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

