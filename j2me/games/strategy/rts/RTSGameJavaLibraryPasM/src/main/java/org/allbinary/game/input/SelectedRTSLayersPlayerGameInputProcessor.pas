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
unit SelectedRTSLayersPlayerGameInputProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, SelectedRTSLayersPlayerGameInput, GameInputProcessor;

type
  {AB:TYPES}
  TSelectedRTSLayersPlayerGameInputProcessor = class(TGameInputProcessor)
  public
    selectedRTSLayersPlayerGameInput: TSelectedRTSLayersPlayerGameInput;
    procedure InitFields;
        constructor Create(selectedRTSLayersPlayerGameInput_: TSelectedRTSLayersPlayerGameInput);
  end;

implementation

{AB:CODE}

procedure TSelectedRTSLayersPlayerGameInputProcessor.InitFields;
begin
  
end;
    

constructor TSelectedRTSLayersPlayerGameInputProcessor.Create(selectedRTSLayersPlayerGameInput_: TSelectedRTSLayersPlayerGameInput);
begin
    inherited Create;
    InitFields;
        Self.selectedRTSLayersPlayerGameInput := selectedRTSLayersPlayerGameInput_;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSelectedRTSLayersPlayerGameInputProcessor, 'org.allbinary.game.input.SelectedRTSLayersPlayerGameInputProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

