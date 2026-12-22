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
// package org.allbinary.game.score.displayable
unit HighScoreUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Command, CommandListener, GameInfo, HighScore, HighScores, HighScoresFactoryInterface, HighScoresHelperBaseInterface, HighScoresResultsListener, MyCanvas, LogUtil, AbeClientInformationInterface, CommonStrings;

type
  {AB:TYPES}
  THighScoreUtil = class(TInterfacedObject, IHighScoresResultsListener)
  public
    logUtil: TLogUtil;
    commonStrings: TCommonStrings;
    highScoresFactoryInterface: IHighScoresFactoryInterface;
    highScoresArray: TArray<THighScores>;
    highScore: THighScore;
    abeClientInformation: IAbeClientInformationInterface;
    gameInfo: TGameInfo;
    highScoresHelper: IHighScoresHelperBaseInterface;
    firstTime: Boolean;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SUBMIT_TEXTBOX_COMMAND: TCommand;
    class function abRead_SUBMIT_TEXTBOX_COMMAND: TCommand; static;
    class property SUBMIT_TEXTBOX_COMMAND: TCommand read abRead_SUBMIT_TEXTBOX_COMMAND;
    procedure InitFields;
    function JavaObject: TObject;
        constructor Create(highScoresFactoryInterface_: IHighScoresFactoryInterface; highScoresHelper: IHighScoresHelperBaseInterface; abeClientInformation: IAbeClientInformationInterface; gameInfo_: TGameInfo; cmdListener: ICommandListener; name: string; highScore_: THighScore);
        procedure setHighScoresArray(highScoresArray: TArray<THighScores>); virtual;
        procedure update(name: string); virtual;
        procedure saveHighScore; virtual;
        procedure submit(myCanvas_: TMyCanvas); virtual;
  end;

implementation
uses
  HighScoreNamePersistanceSingleton, StringMaker, StringUtil;


{AB:CODE}

procedure THighScoreUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.commonStrings := TCommonStrings.getInstance();
  
  
  
  
  
  
  Self.firstTime := True;
end;
class procedure THighScoreUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SUBMIT_TEXTBOX_COMMAND := TCommand.Create('Submit', TStringUtil.getInstance().EMPTY_STRING, TCommand.SCREEN, 1);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function THighScoreUtil.abRead_SUBMIT_TEXTBOX_COMMAND: TCommand;
begin
  abInitStatics();
  Result := abValue_SUBMIT_TEXTBOX_COMMAND;
end;


function THighScoreUtil.JavaObject: TObject;
begin
  Result := Self;
end;
    

constructor THighScoreUtil.Create(highScoresFactoryInterface_: IHighScoresFactoryInterface; highScoresHelper: IHighScoresHelperBaseInterface; abeClientInformation: IAbeClientInformationInterface; gameInfo_: TGameInfo; cmdListener: ICommandListener; name: string; highScore_: THighScore);
begin
    inherited Create;
    InitFields;
        Self.highScoresFactoryInterface := highScoresFactoryInterface_;
        Self.highScoresHelper := highScoresHelper;
        Self.highScoresArray := Self.highScoresHelper.getHighScoresArray();
        Self.highScore := highScore_;
        Self.abeClientInformation := abeClientInformation;
        Self.gameInfo := gameInfo_;
end;
    

procedure THighScoreUtil.setHighScoresArray(highScoresArray: TArray<THighScores>);
begin
        Self.highScoresArray := highScoresArray;
        Self.firstTime := False;
        Self.saveHighScore();
end;
    

procedure THighScoreUtil.update(name: string);
begin
        THighScoreNamePersistanceSingleton.getInstance().save(Self.abeClientInformation, Self.gameInfo, name);
        Self.highScore.setName(name);
end;
    

procedure THighScoreUtil.saveHighScore;
var
  size: Integer;
  highScores_: THighScores;
  highScoresAsString: string;
  index: Integer;
  abT1: TStringMaker;
  abT2: TStringMaker;
begin
        abT1 := nil;
        abT2 := nil;
    try
        Self.logUtil.putF(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(Self.commonStrings.START).append(TStringUtil.getInstance().toString(Self.highScore)).toString(), TJava.Box(Self), 'saveHighScore');
        size := System.Length(Self.highScoresArray);
        if (Self.firstTime) and ((size) = (0)) then begin
            Self.logUtil.putF('Games canvas did not give us any HighScores', TJava.Box(Self), 'saveHighScore');
            Self.highScoresFactoryInterface.fetchHighScores(Self.gameInfo, Self);
            Exit;
        end;
        
        
        for index := 0 to size - 1 do begin
            highScores_ := Self.highScoresArray[index];
            highScores_.addHighScore(Self.highScore);
            highScoresAsString := highScores_.toString();
            Self.logUtil.putF(TJava.AssignFree<TStringMaker>(abT2, TStringMaker.Create()).append('Added/Adding Score: ').append(highScoresAsString).toString(), TJava.Box(Self), 'saveHighScore');
        end;
        Self.highScoresHelper.setHighScoresArray(Self.highScoresArray);
    finally
        abT1.Free;
        abT2.Free;
    end;
end;
    

procedure THighScoreUtil.submit(myCanvas_: TMyCanvas);
var
  commandListener_: ICommandListener;
begin
        commandListener_ := myCanvas_.getCustomCommandListener();
        commandListener_.commandAction(THighScoreUtil.SUBMIT_TEXTBOX_COMMAND, myCanvas_);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(THighScoreUtil, 'org.allbinary.game.score.displayable.HighScoreUtil', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}THighScoreUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.score.displayable.HighScoreUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

