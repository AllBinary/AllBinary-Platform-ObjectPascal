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
// package org.allbinary.game.configuration.persistance
unit GameDifficultyFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGameDifficultyFactory = class(TObject)
  public
    level: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameDifficultyFactory;
    class function abRead_instance: TGameDifficultyFactory; static;
    class property instance: TGameDifficultyFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameDifficultyFactory; static;
        procedure setLevel(level: Integer); virtual;
        function getLevel: Integer; virtual;
  end;

implementation

{AB:CODE}

procedure TGameDifficultyFactory.InitFields;
begin
  Self.level := 0;
end;
class procedure TGameDifficultyFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameDifficultyFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameDifficultyFactory.abRead_instance: TGameDifficultyFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameDifficultyFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameDifficultyFactory.getInstance: TGameDifficultyFactory;
begin
        Exit(TGameDifficultyFactory.instance);
end;
    

procedure TGameDifficultyFactory.setLevel(level: Integer);
begin
        Self.level := level;
end;
    

function TGameDifficultyFactory.getLevel: Integer;
begin
        Exit(Self.level);
end;

function abConstructTGameDifficultyFactory: TObject;
begin
  Result := TGameDifficultyFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameDifficultyFactory, 'org.allbinary.game.configuration.persistance.GameDifficultyFactory', @abConstructTGameDifficultyFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameDifficultyFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.persistance.GameDifficultyFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

