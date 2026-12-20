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
// package org.allbinary.media.audio
unit PlayerStateUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CommonStrings;

type
  {AB:TYPES}
  TPlayerStateUtil = class(TObject)
  public
    commonStrings: TCommonStrings;
    UNREALIZED: string;
    REALIZED: string;
    PREFETCHED: string;
    STARTED: string;
    CLOSED: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPlayerStateUtil;
    class function abRead_instance: TPlayerStateUtil; static;
    class property instance: TPlayerStateUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPlayerStateUtil; static;
        function convert(state: Integer): string; virtual;
  end;

implementation
uses
  Player;


{AB:CODE}

procedure TPlayerStateUtil.InitFields;
begin
  Self.commonStrings := TCommonStrings.getInstance();
  Self.UNREALIZED := 'UNREALIZED';
  Self.REALIZED := 'REALIZED';
  Self.PREFETCHED := 'PREFETCHED';
  Self.STARTED := 'STARTED';
  Self.CLOSED := 'CLOSED';
end;
class procedure TPlayerStateUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPlayerStateUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlayerStateUtil.abRead_instance: TPlayerStateUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPlayerStateUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPlayerStateUtil.getInstance: TPlayerStateUtil;
begin
        Exit(TPlayerStateUtil.instance);
end;
    

function TPlayerStateUtil.convert(state: Integer): string;
begin
        if (state) = (IPlayer.UNREALIZED) then begin
            Exit(Self.UNREALIZED);
        end else if (state) = (IPlayer.REALIZED) then begin
            Exit(Self.REALIZED);
        end else if (state) = (IPlayer.PREFETCHED) then begin
            Exit(Self.PREFETCHED);
        end else if (state) = (IPlayer.STARTED) then begin
            Exit(Self.STARTED);
        end else if (state) = (IPlayer.CLOSED) then begin
            Exit(Self.CLOSED);
        end;
        Exit(Self.commonStrings.UNKNOWN);
end;

function abConstructTPlayerStateUtil: TObject;
begin
  Result := TPlayerStateUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlayerStateUtil, 'org.allbinary.media.audio.PlayerStateUtil', @abConstructTPlayerStateUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlayerStateUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.PlayerStateUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

