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
unit DemoGameMidletState;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TDemoGameMidletState = class(TObject)
  public
        constructor Create;
  end;

implementation

{AB:CODE}
    

constructor TDemoGameMidletState.Create;
begin
    inherited Create;
end;

function abConstructTDemoGameMidletState: TObject;
begin
  Result := TDemoGameMidletState.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDemoGameMidletState, 'org.allbinary.game.midlet.DemoGameMidletState', @abConstructTDemoGameMidletState);
  TJava.ClinitRan;
  {AB:END}

end.

