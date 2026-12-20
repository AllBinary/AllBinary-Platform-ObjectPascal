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
unit HighScoreCommandsFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, HighScoreCommandsBaseFactory;

type
  {AB:TYPES}
  THighScoreCommandsFactory = class(THighScoreCommandsBaseFactory)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: THighScoreCommandsFactory;
    class function abRead_instance: THighScoreCommandsFactory; static;
    class property instance: THighScoreCommandsFactory read abRead_instance;
        class function getInstance: THighScoreCommandsFactory; static;
        constructor Create;
  end;

implementation
uses
  HighScoreCommands, Command;


{AB:CODE}
class procedure THighScoreCommandsFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := THighScoreCommandsFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function THighScoreCommandsFactory.abRead_instance: THighScoreCommandsFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function THighScoreCommandsFactory.getInstance: THighScoreCommandsFactory;
begin
        Exit(THighScoreCommandsFactory.instance);
end;
    

constructor THighScoreCommandsFactory.Create;
begin
        inherited Create(TArray<TCommand>.Create(THighScoreCommands.getInstance().PERSONAL, THighScoreCommands.getInstance().WORLD));
end;

function abConstructTHighScoreCommandsFactory: TObject;
begin
  Result := THighScoreCommandsFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(THighScoreCommandsFactory, 'org.allbinary.game.score.HighScoreCommandsFactory', @abConstructTHighScoreCommandsFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}THighScoreCommandsFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.score.HighScoreCommandsFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

