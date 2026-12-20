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
// package org.allbinary.game.configuration
unit GameConfigurationGauge;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Gauge, GameConfiguration;

type
  {AB:TYPES}
  TGameConfigurationGauge = class(TGauge)
  public
        constructor Create(gameConfiguration_: TGameConfiguration);
  end;

implementation

{AB:CODE}
    

constructor TGameConfigurationGauge.Create(gameConfiguration_: TGameConfiguration);
begin
        inherited Create(gameConfiguration_.getName(), (gameConfiguration_.isModifiable()), ((gameConfiguration_.getMaxValue())) - ((gameConfiguration_.getMinValue())), ((gameConfiguration_.getValue())) - ((gameConfiguration_.getMinValue())));
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameConfigurationGauge, 'org.allbinary.game.configuration.GameConfigurationGauge', nil);
  TJava.ClinitRan;
  {AB:END}

end.

