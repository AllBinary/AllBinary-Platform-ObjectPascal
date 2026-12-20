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
// package org.allbinary.game.score
unit NoScoreable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Scoreable;

type
  {AB:TYPES}
  TNoScoreable = class(TScoreable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNoScoreable;
    class function abRead_SINGLETON: TNoScoreable; static;
    class property SINGLETON: TNoScoreable read abRead_SINGLETON;
        class function getInstance: TNoScoreable; static;
        constructor Create;
        procedure addPoints(points: Integer); override;
        procedure removePoints(points: Integer); override;
  end;

implementation

{AB:CODE}
class procedure TNoScoreable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNoScoreable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoScoreable.abRead_SINGLETON: TNoScoreable;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TNoScoreable.getInstance: TNoScoreable;
begin
        Exit(TNoScoreable.SINGLETON);
end;
    

constructor TNoScoreable.Create;
begin
        inherited Create(0);
end;
    

procedure TNoScoreable.addPoints(points: Integer);
begin
end;
    

procedure TNoScoreable.removePoints(points: Integer);
begin
end;

function abConstructTNoScoreable: TObject;
begin
  Result := TNoScoreable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoScoreable, 'org.allbinary.game.score.NoScoreable', @abConstructTNoScoreable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoScoreable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.score.NoScoreable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

