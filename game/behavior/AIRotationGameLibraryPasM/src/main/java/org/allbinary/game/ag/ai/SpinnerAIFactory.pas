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
// package org.allbinary.game.ag.ai
unit SpinnerAIFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ArtificialIntelligenceInterface, ArtificialIntelligenceInterfaceFactoryInterface, GameInput, AllBinaryLayer, ABHashtable;

type
  {AB:TYPES}
  TSpinnerAIFactory = class(TInterfacedObject, IArtificialIntelligenceInterfaceFactoryInterface)
  public
    function JavaObject: TObject;
    constructor Create;
        function getInstance(hashtable: TABHashtable<TObject, TObject>; ownerLayerInterface: TAllBinaryLayer; gameInput_: TGameInput): IArtificialIntelligenceInterface; virtual;
  end;

implementation
uses
  SpinnerAI, Canvas;


{AB:CODE}

function TSpinnerAIFactory.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TSpinnerAIFactory.Create;
begin
  inherited Create;
end;
    

function TSpinnerAIFactory.getInstance(hashtable: TABHashtable<TObject, TObject>; ownerLayerInterface: TAllBinaryLayer; gameInput_: TGameInput): IArtificialIntelligenceInterface;
var
  direction: TArray<Integer>;
begin
        direction := TArray<Integer>.Create(TCanvas.LEFT);
        Exit(TSpinnerAI.Create(direction, ownerLayerInterface, gameInput_));
end;

function abConstructTSpinnerAIFactory: TObject;
begin
  Result := TSpinnerAIFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSpinnerAIFactory, 'org.allbinary.game.ag.ai.SpinnerAIFactory', @abConstructTSpinnerAIFactory);
  TJava.ClinitRan;
  {AB:END}

end.

