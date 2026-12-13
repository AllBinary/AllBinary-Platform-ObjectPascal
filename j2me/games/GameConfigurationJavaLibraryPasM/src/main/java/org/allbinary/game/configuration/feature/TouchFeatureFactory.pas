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
// package org.allbinary.game.configuration.feature
unit TouchFeatureFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchFeature;

type
  {AB:TYPES}
  TTouchFeatureFactory = class(TObject)
  public
    TOUCH_ENABLED: TTouchFeature;
    SHOW_SCREEN_BUTTONS: TTouchFeature;
    AUTO_HIDE_SHOW_SCREEN_BUTTONS: TTouchFeature;
    HIDE_SCREEN_BUTTONS: TTouchFeature;
    class var abSingletonValue: TTouchFeatureFactory;
    class var abSingletonState: LongInt;
    class function abReadSingleton: TTouchFeatureFactory; static;
    class property instance: TTouchFeatureFactory read abReadSingleton;
    procedure InitFields;
        class function getInstance: TTouchFeatureFactory; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TTouchFeatureFactory.InitFields;
begin
  Self.TOUCH_ENABLED := TTouchFeature.Create('Touch Enabled');
  Self.SHOW_SCREEN_BUTTONS := TTouchFeature.Create('Show');
  Self.AUTO_HIDE_SHOW_SCREEN_BUTTONS := TTouchFeature.Create('Auto Hide (One Level)');
  Self.HIDE_SCREEN_BUTTONS := TTouchFeature.Create('Hide');
end;
class function TTouchFeatureFactory.abReadSingleton: TTouchFeatureFactory;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abSingletonValue := TTouchFeatureFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
  Result := abSingletonValue;
end;

    

class function TTouchFeatureFactory.getInstance: TTouchFeatureFactory;
begin
        Exit(TTouchFeatureFactory.instance);
end;
    

constructor TTouchFeatureFactory.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTTouchFeatureFactory: TObject;
begin
  Result := TTouchFeatureFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchFeatureFactory, 'org.allbinary.game.configuration.feature.TouchFeatureFactory', @abConstructTTouchFeatureFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchFeatureFactory.abReadSingleton();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.feature.TouchFeatureFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

