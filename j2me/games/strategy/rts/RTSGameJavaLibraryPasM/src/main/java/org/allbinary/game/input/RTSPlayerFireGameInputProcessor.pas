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
unit RTSPlayerFireGameInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyEvent, AllBinaryLayerManager, RTSPlayerGameInput, RTSPlayerGameInputProcessor;

type
  {AB:TYPES}
  TRTSPlayerFireGameInputProcessor = class(TRTSPlayerGameInputProcessor)
  public
        constructor Create(rtsPlayerGameInput_: TRTSPlayerGameInput);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;

implementation

{AB:CODE}
    

constructor TRTSPlayerFireGameInputProcessor.Create(rtsPlayerGameInput_: TRTSPlayerGameInput);
begin
        inherited Create(rtsPlayerGameInput_);
end;
    

// throws Exception
procedure TRTSPlayerFireGameInputProcessor.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
        Self.rtsPlayerGameInput.addForRemoval(gameKeyEvent_);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSPlayerFireGameInputProcessor, 'org.allbinary.game.input.RTSPlayerFireGameInputProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

