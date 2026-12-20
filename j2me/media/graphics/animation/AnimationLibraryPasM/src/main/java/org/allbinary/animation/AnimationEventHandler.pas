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
// package org.allbinary.animation
unit AnimationEventHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicEventHandler;

type
  {AB:TYPES}
  TAnimationEventHandler = class(TBasicEventHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_eventHandler: TAnimationEventHandler;
    class function abRead_eventHandler: TAnimationEventHandler; static;
    class property eventHandler: TAnimationEventHandler read abRead_eventHandler;
        constructor Create;
        class function getInstance: TAnimationEventHandler; static;
  end;

implementation

{AB:CODE}
class procedure TAnimationEventHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_eventHandler := TAnimationEventHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAnimationEventHandler.abRead_eventHandler: TAnimationEventHandler;
begin
  abInitStatics();
  Result := abValue_eventHandler;
end;

    

constructor TAnimationEventHandler.Create;
begin
    inherited Create;
end;
    

class function TAnimationEventHandler.getInstance: TAnimationEventHandler;
begin
    TJava.MonitorEnter(nil);
    try
        Exit(TAnimationEventHandler.eventHandler);
    finally
    TJava.MonitorExit(nil);
    end;
end;

function abConstructTAnimationEventHandler: TObject;
begin
  Result := TAnimationEventHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAnimationEventHandler, 'org.allbinary.animation.AnimationEventHandler', @abConstructTAnimationEventHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAnimationEventHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.AnimationEventHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

