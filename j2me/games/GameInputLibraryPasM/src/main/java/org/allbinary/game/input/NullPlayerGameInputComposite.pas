{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input
unit NullPlayerGameInputComposite;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayerManager, PlayerGameInput, PlayerGameInputCompositeInterface, GameInputInterface, NamedInterface;

type
  {AB:TYPES}
  TNullPlayerGameInputComposite = class(TInterfacedObject, IPlayerGameInputCompositeInterface, IGameInputInterface, INamedInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PLAYER_GAME_INPUT_COMPOSITE: TNullPlayerGameInputComposite;
    class function abRead_NULL_PLAYER_GAME_INPUT_COMPOSITE: TNullPlayerGameInputComposite; static;
    class property NULL_PLAYER_GAME_INPUT_COMPOSITE: TNullPlayerGameInputComposite read abRead_NULL_PLAYER_GAME_INPUT_COMPOSITE;
    function JavaObject: TObject;
    constructor Create;
        function getName: string; virtual;
        procedure processInput(layerManager: TAllBinaryLayerManager); virtual;
        procedure initInputProcessors; virtual;
        function getPlayerGameInput: TPlayerGameInput; virtual;
  end;

implementation
uses
  NoPlayerGameInput, StringUtil;


{AB:CODE}
class procedure TNullPlayerGameInputComposite.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PLAYER_GAME_INPUT_COMPOSITE := TNullPlayerGameInputComposite.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullPlayerGameInputComposite.abRead_NULL_PLAYER_GAME_INPUT_COMPOSITE: TNullPlayerGameInputComposite;
begin
  abInitStatics();
  Result := abValue_NULL_PLAYER_GAME_INPUT_COMPOSITE;
end;


function TNullPlayerGameInputComposite.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullPlayerGameInputComposite.Create;
begin
  inherited Create;
end;
    

function TNullPlayerGameInputComposite.getName: string;
begin
        Exit(TStringUtil.getInstance().EMPTY_STRING);
end;
    

// throws Exception
procedure TNullPlayerGameInputComposite.processInput(layerManager: TAllBinaryLayerManager);
begin
end;
    

procedure TNullPlayerGameInputComposite.initInputProcessors;
begin
end;
    

function TNullPlayerGameInputComposite.getPlayerGameInput: TPlayerGameInput;
begin
        Exit(TNoPlayerGameInput.getInstance());
end;

function abConstructTNullPlayerGameInputComposite: TObject;
begin
  Result := TNullPlayerGameInputComposite.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullPlayerGameInputComposite, 'org.allbinary.game.input.NullPlayerGameInputComposite', @abConstructTNullPlayerGameInputComposite);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullPlayerGameInputComposite.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.NullPlayerGameInputComposite', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

