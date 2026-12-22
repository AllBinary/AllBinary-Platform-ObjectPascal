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
// package org.allbinary.game.input.event
unit GameKeyEvent;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject;

type
  {AB:TYPES}
  TGameKeyEvent = class(TAllBinaryEventObject)
  public
    sourceId: Integer;
    repeated: Boolean;
    key: Integer;
    gameActionKey: Integer;
    originalKey: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NONE: TGameKeyEvent;
    class function abRead_NONE: TGameKeyEvent; static;
    class property NONE: TGameKeyEvent read abRead_NONE;
    procedure InitFields;
        class function createEvent(anyType: TObject; sourceId: Integer; key: Integer): TGameKeyEvent; static;
        constructor Create(anyType: TObject; sourceId: Integer; originalKey: Integer; gameActionKey: Integer; key: Integer; repeated: Boolean);
        procedure init(anyType: TObject); virtual;
        procedure setRepeatEvents(repeated: Boolean);
        function hasRepeatEvents: Boolean; virtual;
        function getKey: Integer; virtual;
        function toString: string; override;
        function getOriginalKey: Integer; virtual;
        procedure setOriginalKey(originalKey: Integer); virtual;
        function getGameActionKey: Integer; virtual;
        procedure setGameActionKey(gameActionKey: Integer); virtual;
        function getSourceId: Integer; virtual;
  end;

implementation
uses
  NullUtil, StringMaker;


{AB:CODE}

procedure TGameKeyEvent.InitFields;
begin
  
  
  
  
  
end;
class procedure TGameKeyEvent.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NONE := TGameKeyEvent.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT), -1, -1, -1, -1, False);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameKeyEvent.abRead_NONE: TGameKeyEvent;
begin
  abInitStatics();
  Result := abValue_NONE;
end;

    

class function TGameKeyEvent.createEvent(anyType: TObject; sourceId: Integer; key: Integer): TGameKeyEvent;
begin
        Exit(TGameKeyEvent.Create(TJava.Box(anyType), sourceId, 0, 0, key, False));
end;
    

constructor TGameKeyEvent.Create(anyType: TObject; sourceId: Integer; originalKey: Integer; gameActionKey: Integer; key: Integer; repeated: Boolean);
begin
        inherited Create(anyType);
        InitFields;
        Self.sourceId := sourceId;
        Self.setOriginalKey(originalKey);
        Self.key := key;
        Self.setGameActionKey(gameActionKey);
        Self.setRepeatEvents(repeated);
end;
    

procedure TGameKeyEvent.init(anyType: TObject);
begin
        Self.setSource(TJava.Box(anyType));
end;
    

procedure TGameKeyEvent.setRepeatEvents(repeated: Boolean);
begin
        Self.repeated := repeated;
end;
    

function TGameKeyEvent.hasRepeatEvents: Boolean;
begin
        Exit(Self.repeated);
end;
    

function TGameKeyEvent.getKey: Integer;
begin
        Exit(Self.key);
end;
    

function TGameKeyEvent.toString: string;
var
  stringBuffer: TStringMaker;
begin
        stringBuffer := nil;
    try
        stringBuffer.Free; stringBuffer := nil; stringBuffer := TStringMaker.Create();
        stringBuffer.append(''#10'Key: ');
        stringBuffer.appendint(Self.getKey());
        Exit(stringBuffer.toString());
    finally
        stringBuffer.Free;
    end;
end;
    

function TGameKeyEvent.getOriginalKey: Integer;
begin
        Exit(Self.originalKey);
end;
    

procedure TGameKeyEvent.setOriginalKey(originalKey: Integer);
begin
        Self.originalKey := originalKey;
end;
    

function TGameKeyEvent.getGameActionKey: Integer;
begin
        Exit(Self.gameActionKey);
end;
    

procedure TGameKeyEvent.setGameActionKey(gameActionKey: Integer);
begin
        Self.gameActionKey := gameActionKey;
end;
    

function TGameKeyEvent.getSourceId: Integer;
begin
        Exit(Self.sourceId);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameKeyEvent, 'org.allbinary.game.input.event.GameKeyEvent', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameKeyEvent.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.event.GameKeyEvent', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

