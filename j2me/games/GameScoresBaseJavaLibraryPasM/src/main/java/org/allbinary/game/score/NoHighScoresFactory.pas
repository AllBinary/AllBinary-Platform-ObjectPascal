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
unit NoHighScoresFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameInfo, LogUtil, HighScoresResultsListener, HighScoresHelperBaseInterface, HighScores, HighScoresBase;

type
  {AB:TYPES}
  TNoHighScoresFactory = class(THighScoresBase)
  public
    logUtil: TLogUtil;
    NO_HIGH_SCORES: TArray<THighScores>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNoHighScoresFactory;
    class function abRead_instance: TNoHighScoresFactory; static;
    class property instance: TNoHighScoresFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TNoHighScoresFactory; static;
        constructor Create;
        procedure fetchHighScores(gameInfo_: TGameInfo; highScoresResultsListener_: IHighScoresResultsListener); override;
        function createHighScoresHelper: IHighScoresHelperBaseInterface; override;
  end;

implementation
uses
  HighScoresHelperBase;


{AB:CODE}

procedure TNoHighScoresFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.NO_HIGH_SCORES := nil;
end;
class procedure TNoHighScoresFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNoHighScoresFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoHighScoresFactory.abRead_instance: TNoHighScoresFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TNoHighScoresFactory.getInstance: TNoHighScoresFactory;
begin
        Exit(TNoHighScoresFactory.instance);
end;
    

constructor TNoHighScoresFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TNoHighScoresFactory.fetchHighScores(gameInfo_: TGameInfo; highScoresResultsListener_: IHighScoresResultsListener);
begin
        Self.logUtil.putF('Getting No HighScores', TJava.Box(Self), 'fetchHighScores');
        highScoresResultsListener_.setHighScoresArray(Self.NO_HIGH_SCORES);
end;
    

function TNoHighScoresFactory.createHighScoresHelper: IHighScoresHelperBaseInterface;
begin
        Exit(THighScoresHelperBase.Create());
end;

function abConstructTNoHighScoresFactory: TObject;
begin
  Result := TNoHighScoresFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoHighScoresFactory, 'org.allbinary.game.score.NoHighScoresFactory', @abConstructTNoHighScoresFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoHighScoresFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.score.NoHighScoresFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

