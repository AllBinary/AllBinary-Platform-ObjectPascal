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
// package org.allbinary.game.multiplayer.layer
unit MultiplayerBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TMultiplayerBehavior = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_MULTIPLAYER_BEHAVIOR: TMultiplayerBehavior;
    class function abRead_NULL_MULTIPLAYER_BEHAVIOR: TMultiplayerBehavior; static;
    class property NULL_MULTIPLAYER_BEHAVIOR: TMultiplayerBehavior read abRead_NULL_MULTIPLAYER_BEHAVIOR;
        constructor Create(username: string);
        procedure startTick; virtual;
        procedure endTick; virtual;
        function getApproximateElapsed: Int64; virtual;
  end;

implementation
uses
  StringUtil;


{AB:CODE}
class procedure TMultiplayerBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_MULTIPLAYER_BEHAVIOR := TMultiplayerBehavior.Create(TStringUtil.getInstance().EMPTY_STRING);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMultiplayerBehavior.abRead_NULL_MULTIPLAYER_BEHAVIOR: TMultiplayerBehavior;
begin
  abInitStatics();
  Result := abValue_NULL_MULTIPLAYER_BEHAVIOR;
end;

    

constructor TMultiplayerBehavior.Create(username: string);
begin
    inherited Create;
end;
    

procedure TMultiplayerBehavior.startTick;
begin
end;
    

procedure TMultiplayerBehavior.endTick;
begin
end;
    

function TMultiplayerBehavior.getApproximateElapsed: Int64;
begin
        Exit(0);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMultiplayerBehavior, 'org.allbinary.game.multiplayer.layer.MultiplayerBehavior', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMultiplayerBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.multiplayer.layer.MultiplayerBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

