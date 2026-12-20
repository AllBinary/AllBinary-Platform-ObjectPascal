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
unit NormalJ2MEGameInputMapping;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, InputToGameKeyMapping, J2MEGameInputMapping;

type
  {AB:TYPES}
  TNormalJ2MEGameInputMapping = class(TJ2MEGameInputMapping)
  public
    constructor Create;
        function getDefault: TInputToGameKeyMapping; override;
  end;

implementation
uses
  NormalJ2MEDefaultGameInputMapping;


{AB:CODE}

constructor TNormalJ2MEGameInputMapping.Create;
begin
  inherited Create;
end;
    

function TNormalJ2MEGameInputMapping.getDefault: TInputToGameKeyMapping;
begin
        Exit(TNormalJ2MEDefaultGameInputMapping.Create().getInputMapping());
end;

function abConstructTNormalJ2MEGameInputMapping: TObject;
begin
  Result := TNormalJ2MEGameInputMapping.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNormalJ2MEGameInputMapping, 'org.allbinary.game.input.NormalJ2MEGameInputMapping', @abConstructTNormalJ2MEGameInputMapping);
  TJava.ClinitRan;
  {AB:END}

end.

