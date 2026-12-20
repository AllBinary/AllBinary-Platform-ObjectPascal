{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
unit UnitGameInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameInputProcessor, UnitLayer;

type
  {AB:TYPES}
  TUnitGameInputProcessor = class(TGameInputProcessor)
  public
    unitLayer: TUnitLayer;
    procedure InitFields;
        constructor Create(unitLayer_: TUnitLayer);
  end;

implementation

{AB:CODE}

procedure TUnitGameInputProcessor.InitFields;
begin
  
end;
    

constructor TUnitGameInputProcessor.Create(unitLayer_: TUnitLayer);
begin
    inherited Create;
    InitFields;
        Self.unitLayer := unitLayer_;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TUnitGameInputProcessor, 'org.allbinary.game.layer.unit.UnitGameInputProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

