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
unit GameBeginSound;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Sound, CompositeSound;

type
  {AB:TYPES}
  // Use 8hz16bitmono for most J2ME
  TGameBeginSound = class(TCompositeSound)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_soundInterface: TSound;
    class function abRead_soundInterface: TSound; static;
    class property soundInterface: TSound read abRead_soundInterface write abValue_soundInterface;
        constructor Create;
        class function getInstance: TSound; static;
  end;

implementation

{AB:CODE}
class procedure TGameBeginSound.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_soundInterface := TGameBeginSound.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameBeginSound.abRead_soundInterface: TSound;
begin
  abInitStatics();
  Result := abValue_soundInterface;
end;

    

constructor TGameBeginSound.Create;
begin
        inherited Create('resource:/wav/begin.wav');
end;
    

class function TGameBeginSound.getInstance: TSound;
begin
        Exit(TGameBeginSound.soundInterface);
end;

function abConstructTGameBeginSound: TObject;
begin
  Result := TGameBeginSound.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameBeginSound, 'org.allbinary.media.audio.GameBeginSound', @abConstructTGameBeginSound);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameBeginSound.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.GameBeginSound', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

