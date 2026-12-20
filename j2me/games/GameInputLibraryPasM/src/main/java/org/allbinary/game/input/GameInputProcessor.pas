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
// package org.allbinary.game.input
unit GameInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyEvent, AllBinaryLayerManager;

type
  {AB:TYPES}
  TGameInputProcessor = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameInputProcessor;
    class function abRead_instance: TGameInputProcessor; static;
    class property instance: TGameInputProcessor read abRead_instance;
        class function getInstance: TGameInputProcessor; static;
        constructor Create;
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); virtual;
        procedure processReleasedEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); virtual;
        procedure processAnalog(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent; analogValue: Integer); virtual;
        procedure process(allbinaryLayerManager_: TAllBinaryLayerManager; keyAsInteger: Integer); virtual;
        procedure processReleased(allbinaryLayerManager_: TAllBinaryLayerManager; keyAsInteger: Integer); virtual;
  end;

implementation

{AB:CODE}
class procedure TGameInputProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameInputProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameInputProcessor.abRead_instance: TGameInputProcessor;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TGameInputProcessor.getInstance: TGameInputProcessor;
begin
        Exit(TGameInputProcessor.instance);
end;
    

constructor TGameInputProcessor.Create;
begin
    inherited Create;
end;
    

// throws Exception
procedure TGameInputProcessor.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
end;
    

// throws Exception
procedure TGameInputProcessor.processReleasedEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
end;
    

// throws Exception
procedure TGameInputProcessor.processAnalog(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent; analogValue: Integer);
begin
end;
    

// throws Exception
procedure TGameInputProcessor.process(allbinaryLayerManager_: TAllBinaryLayerManager; keyAsInteger: Integer);
begin
end;
    

// throws Exception
procedure TGameInputProcessor.processReleased(allbinaryLayerManager_: TAllBinaryLayerManager; keyAsInteger: Integer);
begin
end;

function abConstructTGameInputProcessor: TObject;
begin
  Result := TGameInputProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameInputProcessor, 'org.allbinary.game.input.GameInputProcessor', @abConstructTGameInputProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameInputProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.GameInputProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

