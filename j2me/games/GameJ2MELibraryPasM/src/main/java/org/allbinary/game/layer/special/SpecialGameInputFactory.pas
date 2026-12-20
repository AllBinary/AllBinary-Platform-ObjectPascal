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
// package org.allbinary.game.layer.special
unit SpecialGameInputFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, SpecialGameInput;

type
  {AB:TYPES}
  TSpecialGameInputFactory = class(TObject)
  public
    class var NO_SPECIAL_GAME_INPUT: TSpecialGameInput;
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TSpecialGameInputFactory.Create;
begin
  inherited Create;
end;

function abConstructTSpecialGameInputFactory: TObject;
begin
  Result := TSpecialGameInputFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSpecialGameInputFactory, 'org.allbinary.game.layer.special.SpecialGameInputFactory', @abConstructTSpecialGameInputFactory);
  try
  TSpecialGameInputFactory.NO_SPECIAL_GAME_INPUT := TSpecialGameInput.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.special.SpecialGameInputFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

