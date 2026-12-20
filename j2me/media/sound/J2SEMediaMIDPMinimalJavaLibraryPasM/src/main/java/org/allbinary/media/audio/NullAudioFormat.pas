{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.media.audio
unit NullAudioFormat;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, JavaxSoundSampled;

type
  {AB:TYPES}
  TNullAudioFormat = class(TObject)
  public
    class var NULL_AUDIO_FORMAT: TAudioFormat;
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TNullAudioFormat.Create;
begin
  inherited Create;
end;

function abConstructTNullAudioFormat: TObject;
begin
  Result := TNullAudioFormat.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullAudioFormat, 'org.allbinary.media.audio.NullAudioFormat', @abConstructTNullAudioFormat);
  try
  TNullAudioFormat.NULL_AUDIO_FORMAT := TAudioFormat.Create(TAudioFormat.Encoding.PCM_UNSIGNED, 0.0, 0, 0, 0, 0.0, False);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.NullAudioFormat', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

