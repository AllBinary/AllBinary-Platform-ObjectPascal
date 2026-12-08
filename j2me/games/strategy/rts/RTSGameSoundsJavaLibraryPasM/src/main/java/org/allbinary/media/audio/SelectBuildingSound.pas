{
 
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
}
// Generated Code Do Not Modify
// package org.allbinary.media.audio
unit SelectBuildingSound;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CompositeSound, Sound;

type
  {AB:TYPES}
  TSelectBuildingSound = class(TCompositeSound)
  public
    class var soundInterface: TSound;
        constructor Create;
        class function getInstance: TSound; static;
  end;

implementation

{AB:CODE}
    

constructor TSelectBuildingSound.Create;
begin
        inherited Create('resource:/wav/select_building.wav');
end;
    

class function TSelectBuildingSound.getInstance: TSound;
begin
        Exit(TSelectBuildingSound.soundInterface);
end;

initialization
  {AB:INITIALIZATION}
  try
  TSelectBuildingSound.soundInterface := TSelectBuildingSound.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.audio.SelectBuildingSound', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

