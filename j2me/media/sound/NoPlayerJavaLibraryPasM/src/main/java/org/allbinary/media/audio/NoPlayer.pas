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
// package org.allbinary.media.audio
unit NoPlayer;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Control, BasicPlayer;

type
  {AB:TYPES}
  TNoPlayer = class(TBasicPlayer)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NO_PLAYER: TNoPlayer;
    class function abRead_NO_PLAYER: TNoPlayer; static;
    class property NO_PLAYER: TNoPlayer read abRead_NO_PLAYER;
        constructor Create;
        procedure close; override;
        function getContentType: string; override;
        function getControl(controlType: string): TControl; override;
        function getControls: TArray<TControl>; override;
  end;

implementation
uses
  NullControl, StringUtil;


{AB:CODE}
class procedure TNoPlayer.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NO_PLAYER := TNoPlayer.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoPlayer.abRead_NO_PLAYER: TNoPlayer;
begin
  abInitStatics();
  Result := abValue_NO_PLAYER;
end;

    

constructor TNoPlayer.Create;
begin
    inherited Create;
end;
    

procedure TNoPlayer.close;
begin
end;
    

function TNoPlayer.getContentType: string;
begin
        Exit(TStringUtil.getInstance().NULL_STRING);
end;
    

function TNoPlayer.getControl(controlType: string): TControl;
begin
        Exit(TNullControl.Create());
end;
    

function TNoPlayer.getControls: TArray<TControl>;
begin
        Exit(nil);
end;

function abConstructTNoPlayer: TObject;
begin
  Result := TNoPlayer.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoPlayer, 'org.allbinary.media.audio.NoPlayer', @abConstructTNoPlayer);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoPlayer.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.NoPlayer', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

