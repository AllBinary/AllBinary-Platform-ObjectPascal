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
// package org.allbinary.media.graphics.geography.map.racetrack
unit RaceTrackGameFeature;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameFeature;

type
  {AB:TYPES}
  TRaceTrackGameFeature = class(TGameFeature)
  public
    class var MINI_MAP: TGameFeature;
    class var AUTO_FINISH_AI: TGameFeature;
        constructor Create(name: string);
  end;

implementation

{AB:CODE}
    

constructor TRaceTrackGameFeature.Create(name: string);
begin
        inherited Create(name);
end;

initialization
  {AB:INITIALIZATION}
  try
  TRaceTrackGameFeature.MINI_MAP := TRaceTrackGameFeature.Create('Mini Map');
  TRaceTrackGameFeature.AUTO_FINISH_AI := TRaceTrackGameFeature.Create('Auto Finish AI');
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

