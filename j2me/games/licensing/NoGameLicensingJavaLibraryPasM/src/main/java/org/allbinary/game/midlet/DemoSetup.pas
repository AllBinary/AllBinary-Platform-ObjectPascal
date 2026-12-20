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
// package org.allbinary.game.midlet
unit DemoSetup;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameMidlet;

type
  {AB:TYPES}
  TDemoSetup = class(TObject)
  public
    constructor Create;
        procedure init(gameMidlet_: TGameMidlet); virtual;
  end;

implementation

{AB:CODE}

constructor TDemoSetup.Create;
begin
  inherited Create;
end;
    

procedure TDemoSetup.init(gameMidlet_: TGameMidlet);
begin
end;

function abConstructTDemoSetup: TObject;
begin
  Result := TDemoSetup.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDemoSetup, 'org.allbinary.game.midlet.DemoSetup', @abConstructTDemoSetup);
  TJava.ClinitRan;
  {AB:END}

end.

