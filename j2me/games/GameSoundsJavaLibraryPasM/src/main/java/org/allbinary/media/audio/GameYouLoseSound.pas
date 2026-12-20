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
unit GameYouLoseSound;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Sound, CompositeSound;

type
  {AB:TYPES}
  // Use 8hz16bitmono for most J2ME
  TGameYouLoseSound = class(TCompositeSound)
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
class procedure TGameYouLoseSound.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_soundInterface := TGameYouLoseSound.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameYouLoseSound.abRead_soundInterface: TSound;
begin
  abInitStatics();
  Result := abValue_soundInterface;
end;

    

constructor TGameYouLoseSound.Create;
begin
        inherited Create('resource:/wav/youlose.wav');
end;
    

class function TGameYouLoseSound.getInstance: TSound;
begin
        Exit(TGameYouLoseSound.soundInterface);
end;

function abConstructTGameYouLoseSound: TObject;
begin
  Result := TGameYouLoseSound.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameYouLoseSound, 'org.allbinary.media.audio.GameYouLoseSound', @abConstructTGameYouLoseSound);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameYouLoseSound.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.GameYouLoseSound', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

