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
unit NormalJ2MEDefaultGameInputMapping;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PersistentInputMapping;

type
  {AB:TYPES}
  TNormalJ2MEDefaultGameInputMapping = class(TPersistentInputMapping)
  public
        constructor Create;
  end;

implementation
uses
  GameKeyFactory, GamePersistanceStrings, InputToGameKeyMapping;


{AB:CODE}
    

constructor TNormalJ2MEDefaultGameInputMapping.Create;
var
  inputToGameKeyMapping_: TInputToGameKeyMapping;
  gameKeyFactory_: TGameKeyFactory;
begin
        inherited Create(TGamePersistanceStrings.getInstance().DEFAULT_INPUT_MAPPING_RECORD_ID);
        inputToGameKeyMapping_ := Self.getInputMapping();
        gameKeyFactory_ := TGameKeyFactory.getInstance();
        inputToGameKeyMapping_.add(gameKeyFactory_.UP, gameKeyFactory_.KEY_NUM2);
        inputToGameKeyMapping_.add(gameKeyFactory_.LEFT, gameKeyFactory_.KEY_NUM4);
        inputToGameKeyMapping_.add(gameKeyFactory_.RIGHT, gameKeyFactory_.KEY_NUM6);
        inputToGameKeyMapping_.add(gameKeyFactory_.DOWN, gameKeyFactory_.KEY_NUM8);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM1, gameKeyFactory_.GAME_A);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM3, gameKeyFactory_.GAME_B);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM7, gameKeyFactory_.GAME_C);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM9, gameKeyFactory_.GAME_D);
        inputToGameKeyMapping_.add(gameKeyFactory_.LEVEL_DOWN, gameKeyFactory_.LEVEL_DOWN);
        inputToGameKeyMapping_.add(gameKeyFactory_.LEVEL_UP, gameKeyFactory_.LEVEL_UP);
        inputToGameKeyMapping_.add(gameKeyFactory_.UP, gameKeyFactory_.UP);
        inputToGameKeyMapping_.add(gameKeyFactory_.DOWN, gameKeyFactory_.DOWN);
        inputToGameKeyMapping_.add(gameKeyFactory_.LEFT, gameKeyFactory_.LEFT);
        inputToGameKeyMapping_.add(gameKeyFactory_.RIGHT, gameKeyFactory_.RIGHT);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_POUND, gameKeyFactory_.KEY_POUND);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_STAR, gameKeyFactory_.KEY_STAR);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM1, gameKeyFactory_.KEY_NUM1);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM3, gameKeyFactory_.KEY_NUM3);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM5, gameKeyFactory_.KEY_NUM5);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM7, gameKeyFactory_.KEY_NUM7);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM9, gameKeyFactory_.KEY_NUM9);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM0, gameKeyFactory_.KEY_NUM0);
        inputToGameKeyMapping_.add(gameKeyFactory_.KEY_NUM1, gameKeyFactory_.FIRE);
end;

function abConstructTNormalJ2MEDefaultGameInputMapping: TObject;
begin
  Result := TNormalJ2MEDefaultGameInputMapping.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNormalJ2MEDefaultGameInputMapping, 'org.allbinary.game.input.NormalJ2MEDefaultGameInputMapping', @abConstructTNormalJ2MEDefaultGameInputMapping);
  TJava.ClinitRan;
  {AB:END}

end.

