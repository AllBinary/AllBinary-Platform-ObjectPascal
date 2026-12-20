{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior
unit GameLayerBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGameLayerBehavior = class(TObject)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TGameLayerBehavior.Create;
begin
  inherited Create;
end;

function abConstructTGameLayerBehavior: TObject;
begin
  Result := TGameLayerBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameLayerBehavior, 'org.allbinary.game.layer.behavior.GameLayerBehavior', @abConstructTGameLayerBehavior);
  TJava.ClinitRan;
  {AB:END}

end.

