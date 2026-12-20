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
unit NoPlayerGameInput;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyEvent, PlayerGameInput;

type
  {AB:TYPES}
  TNoPlayerGameInput = class(TPlayerGameInput)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNoPlayerGameInput;
    class function abRead_SINGLETON: TNoPlayerGameInput; static;
    class property SINGLETON: TNoPlayerGameInput read abRead_SINGLETON;
        class function getInstance: TNoPlayerGameInput; static;
        constructor Create;
        procedure onDownGameKeyEvent(gameKeyEvent_: TGameKeyEvent); override;
        procedure onUpGameKeyEvent(gameKeyEvent_: TGameKeyEvent); override;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}
class procedure TNoPlayerGameInput.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNoPlayerGameInput.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoPlayerGameInput.abRead_SINGLETON: TNoPlayerGameInput;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TNoPlayerGameInput.getInstance: TNoPlayerGameInput;
begin
        Exit(TNoPlayerGameInput.SINGLETON);
end;
    

constructor TNoPlayerGameInput.Create;
begin
        inherited Create(TBasicArrayListD.Create(), TBasicArrayListD.Create(), -1);
end;
    

procedure TNoPlayerGameInput.onDownGameKeyEvent(gameKeyEvent_: TGameKeyEvent);
begin
    TJava.MonitorEnter(Self);
    try
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

procedure TNoPlayerGameInput.onUpGameKeyEvent(gameKeyEvent_: TGameKeyEvent);
begin
    TJava.MonitorEnter(Self);
    try
    finally
    TJava.MonitorExit(Self);
    end;
end;

function abConstructTNoPlayerGameInput: TObject;
begin
  Result := TNoPlayerGameInput.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoPlayerGameInput, 'org.allbinary.game.input.NoPlayerGameInput', @abConstructTNoPlayerGameInput);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoPlayerGameInput.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.NoPlayerGameInput', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

