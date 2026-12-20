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
unit SelectSound;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Sound, CompositeSound;

type
  {AB:TYPES}
  // Use 8hz16bitmono for most J2ME
  TSelectSound = class(TCompositeSound)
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
class procedure TSelectSound.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_soundInterface := TSelectSound.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSelectSound.abRead_soundInterface: TSound;
begin
  abInitStatics();
  Result := abValue_soundInterface;
end;

    

constructor TSelectSound.Create;
begin
        inherited Create('resource:/wav/select.wav');
end;
    

class function TSelectSound.getInstance: TSound;
begin
        Exit(TSelectSound.soundInterface);
end;

function abConstructTSelectSound: TObject;
begin
  Result := TSelectSound.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSelectSound, 'org.allbinary.media.audio.SelectSound', @abConstructTSelectSound);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSelectSound.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.SelectSound', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

