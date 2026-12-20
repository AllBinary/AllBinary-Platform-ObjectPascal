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
// package org.allbinary.graphics.displayable.screen
unit AboutCommandProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Canvas, Command, CommandListener;

type
  {AB:TYPES}
  TAboutCommandProcessor = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAboutCommandProcessor;
    class function abRead_instance: TAboutCommandProcessor; static;
    class property instance: TAboutCommandProcessor read abRead_instance;
    constructor Create;
        class function getInstance: TAboutCommandProcessor; static;
        procedure process(midletCommandListener: ICommandListener; command_: TCommand; canvas_: TCanvas); virtual;
  end;

implementation

{AB:CODE}
class procedure TAboutCommandProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAboutCommandProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAboutCommandProcessor.abRead_instance: TAboutCommandProcessor;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAboutCommandProcessor.Create;
begin
  inherited Create;
end;
    

class function TAboutCommandProcessor.getInstance: TAboutCommandProcessor;
begin
        Exit(TAboutCommandProcessor.instance);
end;
    

procedure TAboutCommandProcessor.process(midletCommandListener: ICommandListener; command_: TCommand; canvas_: TCanvas);
begin
        midletCommandListener.commandAction(command_, canvas_);
end;

function abConstructTAboutCommandProcessor: TObject;
begin
  Result := TAboutCommandProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAboutCommandProcessor, 'org.allbinary.graphics.displayable.screen.AboutCommandProcessor', @abConstructTAboutCommandProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAboutCommandProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.screen.AboutCommandProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

