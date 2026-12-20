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
// package org.allbinary.game.input
unit ScrollMapGameInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ScrollMapPlayerGameInput, GameInputProcessor;

type
  {AB:TYPES}
  TScrollMapGameInputProcessor = class(TGameInputProcessor)
  public
    scrollMapPlayerGameInput: TScrollMapPlayerGameInput;
    procedure InitFields;
        constructor Create(scrollMapPlayerGameInput_: TScrollMapPlayerGameInput);
  end;

implementation

{AB:CODE}

procedure TScrollMapGameInputProcessor.InitFields;
begin
  
end;
    

constructor TScrollMapGameInputProcessor.Create(scrollMapPlayerGameInput_: TScrollMapPlayerGameInput);
begin
    inherited Create;
    InitFields;
        Self.scrollMapPlayerGameInput := scrollMapPlayerGameInput_;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScrollMapGameInputProcessor, 'org.allbinary.game.input.ScrollMapGameInputProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

