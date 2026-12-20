{
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input
unit RTSPlayerGameInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RTSPlayerGameInput, GameInputProcessor;

type
  {AB:TYPES}
  TRTSPlayerGameInputProcessor = class(TGameInputProcessor)
  public
    rtsPlayerGameInput: TRTSPlayerGameInput;
    procedure InitFields;
        constructor Create(rtsPlayerGameInput_: TRTSPlayerGameInput);
  end;

implementation

{AB:CODE}

procedure TRTSPlayerGameInputProcessor.InitFields;
begin
  
end;
    

constructor TRTSPlayerGameInputProcessor.Create(rtsPlayerGameInput_: TRTSPlayerGameInput);
begin
    inherited Create;
    InitFields;
        Self.rtsPlayerGameInput := rtsPlayerGameInput_;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSPlayerGameInputProcessor, 'org.allbinary.game.input.RTSPlayerGameInputProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

