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
unit EarlySoundsFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Sound, BaseSoundsFactory;

type
  {AB:TYPES}
  TEarlySoundsFactory = class(TBaseSoundsFactory)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TEarlySoundsFactory;
    class function abRead_instance: TEarlySoundsFactory; static;
    class property instance: TEarlySoundsFactory read abRead_instance;
    constructor Create;
        function getSoundInterfaceArray: TArray<TSound>; override;
        class function getInstance: TEarlySoundsFactory; static;
  end;

implementation
uses
  SelectSound, ErrorSound;


{AB:CODE}
class procedure TEarlySoundsFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TEarlySoundsFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TEarlySoundsFactory.abRead_instance: TEarlySoundsFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TEarlySoundsFactory.Create;
begin
  inherited Create;
end;
    

// throws Exception
function TEarlySoundsFactory.getSoundInterfaceArray: TArray<TSound>;
var
  soundInterfaceArray: TArray<TSound>;
  index: Integer;
begin
        soundInterfaceArray := TJava.NewArray<TSound>(2);
        index := 0;
        soundInterfaceArray[TJava.PostInc(index)] := TSelectSound.getInstance();
        soundInterfaceArray[TJava.PostInc(index)] := TErrorSound.getInstance();
        Exit(soundInterfaceArray);
end;
    

class function TEarlySoundsFactory.getInstance: TEarlySoundsFactory;
begin
        Exit(TEarlySoundsFactory.instance);
end;

function abConstructTEarlySoundsFactory: TObject;
begin
  Result := TEarlySoundsFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TEarlySoundsFactory, 'org.allbinary.media.audio.EarlySoundsFactory', @abConstructTEarlySoundsFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TEarlySoundsFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.EarlySoundsFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

