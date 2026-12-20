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
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_MINI_MAP: TGameFeature;
    class function abRead_MINI_MAP: TGameFeature; static;
    class property MINI_MAP: TGameFeature read abRead_MINI_MAP;
    class var abValue_AUTO_FINISH_AI: TGameFeature;
    class function abRead_AUTO_FINISH_AI: TGameFeature; static;
    class property AUTO_FINISH_AI: TGameFeature read abRead_AUTO_FINISH_AI;
        constructor Create(name: string);
  end;

implementation

{AB:CODE}
class procedure TRaceTrackGameFeature.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_MINI_MAP := TRaceTrackGameFeature.Create('Mini Map');
      abValue_AUTO_FINISH_AI := TRaceTrackGameFeature.Create('Auto Finish AI');
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRaceTrackGameFeature.abRead_MINI_MAP: TGameFeature;
begin
  abInitStatics();
  Result := abValue_MINI_MAP;
end;

class function TRaceTrackGameFeature.abRead_AUTO_FINISH_AI: TGameFeature;
begin
  abInitStatics();
  Result := abValue_AUTO_FINISH_AI;
end;

    

constructor TRaceTrackGameFeature.Create(name: string);
begin
        inherited Create(name);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRaceTrackGameFeature, 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRaceTrackGameFeature.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

