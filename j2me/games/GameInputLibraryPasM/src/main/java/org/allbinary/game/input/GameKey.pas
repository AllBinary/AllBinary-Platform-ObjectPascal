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
unit GameKey;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Input;

type
  {AB:TYPES}
  TGameKey = class(TInput)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_GAME_KEY: TGameKey;
    class function abRead_NULL_GAME_KEY: TGameKey; static;
    class property NULL_GAME_KEY: TGameKey read abRead_NULL_GAME_KEY;
        constructor Create(key: Integer; name: string);
        function toString: string; override;
  end;

implementation
uses
  StringMaker, StringUtil;


{AB:CODE}
class procedure TGameKey.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_GAME_KEY := TGameKey.Create(-1, TStringUtil.getInstance().NULL_STRING);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameKey.abRead_NULL_GAME_KEY: TGameKey;
begin
  abInitStatics();
  Result := abValue_NULL_GAME_KEY;
end;

    

constructor TGameKey.Create(key: Integer; name: string);
begin
        inherited Create(key, name);
end;
    

function TGameKey.toString: string;
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Exit(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append('GameKey ').append(inherited toString()).toString());
    finally
        abT1.Free;
    end;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameKey, 'org.allbinary.game.input.GameKey', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameKey.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.GameKey', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

