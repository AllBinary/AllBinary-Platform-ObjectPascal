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
    class var gameFeatureListener: TChangedGameFeatureListener;
    constructor Create;
        class function getInstance: TChangedGameFeatureListener; static;
        function isChangedGameConfiguration(gameConfiguration_: TGameConfiguration): Boolean; virtual;
  end;

implementation

{AB:CODE}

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

initialization
  {AB:INITIALIZATION}
  try
  TChangedGameFeatureListener.gameFeatureListener := TChangedGameFeatureListener.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.event.ChangedGameFeatureListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

