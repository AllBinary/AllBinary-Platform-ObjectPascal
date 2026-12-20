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
// package org.allbinary.game.score
unit HighScoreCommands;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Command;

type
  {AB:TYPES}
  THighScoreCommands = class(TObject)
  public
    DISPLAY: TCommand;
    PERSONAL: TCommand;
    WORLD: TCommand;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: THighScoreCommands;
    class function abRead_instance: THighScoreCommands; static;
    class property instance: THighScoreCommands read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: THighScoreCommands; static;
  end;

implementation
uses
  StringUtil;


{AB:CODE}

procedure THighScoreCommands.InitFields;
begin
  Self.DISPLAY := TCommand.Create('Scores', TStringUtil.getInstance().EMPTY_STRING, TCommand.SCREEN, 1);
  Self.PERSONAL := TCommand.Create('Personal', TStringUtil.getInstance().EMPTY_STRING, TCommand.SCREEN, 1);
  Self.WORLD := TCommand.Create('World', TStringUtil.getInstance().EMPTY_STRING, TCommand.SCREEN, 1);
end;
class procedure THighScoreCommands.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := THighScoreCommands.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function THighScoreCommands.abRead_instance: THighScoreCommands;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor THighScoreCommands.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function THighScoreCommands.getInstance: THighScoreCommands;
begin
        Exit(THighScoreCommands.instance);
end;

function abConstructTHighScoreCommands: TObject;
begin
  Result := THighScoreCommands.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(THighScoreCommands, 'org.allbinary.game.score.HighScoreCommands', @abConstructTHighScoreCommands);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}THighScoreCommands.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.score.HighScoreCommands', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

