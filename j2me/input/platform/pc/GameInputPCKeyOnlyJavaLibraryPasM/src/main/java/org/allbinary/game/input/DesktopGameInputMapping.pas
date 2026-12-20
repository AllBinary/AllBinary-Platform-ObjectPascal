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
unit DesktopGameInputMapping;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, InputToGameKeyMapping, PCGameInputMapping;

type
  {AB:TYPES}
  TDesktopGameInputMapping = class(TPCGameInputMapping)
  public
    constructor Create;
        function getDefault: TInputToGameKeyMapping; override;
  end;

implementation
uses
  DesktopDefaultGameInputMapping;


{AB:CODE}

constructor TDesktopGameInputMapping.Create;
begin
  inherited Create;
end;
    

function TDesktopGameInputMapping.getDefault: TInputToGameKeyMapping;
begin
        Exit(TDesktopDefaultGameInputMapping.Create().getInputMapping());
end;

function abConstructTDesktopGameInputMapping: TObject;
begin
  Result := TDesktopGameInputMapping.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDesktopGameInputMapping, 'org.allbinary.game.input.DesktopGameInputMapping', @abConstructTDesktopGameInputMapping);
  TJava.ClinitRan;
  {AB:END}

end.

