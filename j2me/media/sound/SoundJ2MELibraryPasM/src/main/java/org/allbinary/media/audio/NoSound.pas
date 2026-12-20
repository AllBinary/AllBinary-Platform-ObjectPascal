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
unit NoSound;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Sound;

type
  {AB:TYPES}
  TNoSound = class(TSound)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNoSound;
    class function abRead_instance: TNoSound; static;
    class property instance: TNoSound read abRead_instance;
        class function getInstance: TNoSound; static;
        constructor Create;
  end;

implementation
uses
  NoPlayer, StringUtil;


{AB:CODE}
class procedure TNoSound.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNoSound.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoSound.abRead_instance: TNoSound;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TNoSound.getInstance: TNoSound;
begin
        Exit(TNoSound.instance);
end;
    

constructor TNoSound.Create;
begin
        inherited Create(TStringUtil.getInstance().EMPTY_STRING);
        Self.setPlayerP(TNoPlayer.NO_PLAYER);
end;

function abConstructTNoSound: TObject;
begin
  Result := TNoSound.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoSound, 'org.allbinary.media.audio.NoSound', @abConstructTNoSound);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoSound.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.NoSound', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

