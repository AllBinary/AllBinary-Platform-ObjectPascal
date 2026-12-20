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
// package org.allbinary.game.configuration.event
unit ChangedGameFeatureListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameConfiguration, BaseChangedGameFeatureListener;

type
  {AB:TYPES}
  TChangedGameFeatureListener = class(TBaseChangedGameFeatureListener)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_gameFeatureListener: TChangedGameFeatureListener;
    class function abRead_gameFeatureListener: TChangedGameFeatureListener; static;
    class property gameFeatureListener: TChangedGameFeatureListener read abRead_gameFeatureListener;
    constructor Create;
        class function getInstance: TChangedGameFeatureListener; static;
        function isChangedGameConfiguration(gameConfiguration_: TGameConfiguration): Boolean; virtual;
  end;

implementation

{AB:CODE}
class procedure TChangedGameFeatureListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_gameFeatureListener := TChangedGameFeatureListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TChangedGameFeatureListener.abRead_gameFeatureListener: TChangedGameFeatureListener;
begin
  abInitStatics();
  Result := abValue_gameFeatureListener;
end;


constructor TChangedGameFeatureListener.Create;
begin
  inherited Create;
end;
    

class function TChangedGameFeatureListener.getInstance: TChangedGameFeatureListener;
begin
        Exit(TChangedGameFeatureListener.gameFeatureListener);
end;
    

function TChangedGameFeatureListener.isChangedGameConfiguration(gameConfiguration_: TGameConfiguration): Boolean;
begin
        Exit(Self.list.contains(TJava.Box(gameConfiguration_)));
end;

function abConstructTChangedGameFeatureListener: TObject;
begin
  Result := TChangedGameFeatureListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TChangedGameFeatureListener, 'org.allbinary.game.configuration.event.ChangedGameFeatureListener', @abConstructTChangedGameFeatureListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TChangedGameFeatureListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.event.ChangedGameFeatureListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

