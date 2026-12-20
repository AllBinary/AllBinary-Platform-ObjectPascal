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
// package org.allbinary.ag.weapon.media.audio
unit DropWeaponSound;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CompositeSound, Sound;

type
  {AB:TYPES}
  TDropWeaponSound = class(TCompositeSound)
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
class procedure TDropWeaponSound.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_soundInterface := TDropWeaponSound.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDropWeaponSound.abRead_soundInterface: TSound;
begin
  abInitStatics();
  Result := abValue_soundInterface;
end;

    

constructor TDropWeaponSound.Create;
begin
        inherited Create('resource:/wav/mine.wav');
end;
    

class function TDropWeaponSound.getInstance: TSound;
begin
        Exit(TDropWeaponSound.soundInterface);
end;

function abConstructTDropWeaponSound: TObject;
begin
  Result := TDropWeaponSound.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDropWeaponSound, 'org.allbinary.ag.weapon.media.audio.DropWeaponSound', @abConstructTDropWeaponSound);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDropWeaponSound.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.ag.weapon.media.audio.DropWeaponSound', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

