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
unit ScrollMapRightGameInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyEvent, AllBinaryLayerManager, ScrollMapPlayerGameInput, ScrollMapGameInputProcessor;

type
  {AB:TYPES}
  TScrollMapRightGameInputProcessor = class(TScrollMapGameInputProcessor)
  public
        constructor Create(scrollMapPlayerGameInput_: TScrollMapPlayerGameInput);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;

implementation

{AB:CODE}
    

constructor TScrollMapRightGameInputProcessor.Create(scrollMapPlayerGameInput_: TScrollMapPlayerGameInput);
begin
        inherited Create(scrollMapPlayerGameInput_);
end;
    

// throws Exception
procedure TScrollMapRightGameInputProcessor.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
        Self.scrollMapPlayerGameInput.right();
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScrollMapRightGameInputProcessor, 'org.allbinary.game.input.ScrollMapRightGameInputProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

