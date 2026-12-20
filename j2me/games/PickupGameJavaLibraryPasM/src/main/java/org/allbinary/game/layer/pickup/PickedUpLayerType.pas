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
// package org.allbinary.game.layer.pickup
unit PickedUpLayerType;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPickedUpLayerType = class(TObject)
  public
    name: string;
    procedure InitFields;
        constructor Create(name: string);
        function toString: string; override;
  end;

implementation

{AB:CODE}

procedure TPickedUpLayerType.InitFields;
begin
  
end;
    

constructor TPickedUpLayerType.Create(name: string);
begin
    inherited Create;
    InitFields;
        Self.name := name;
end;
    

function TPickedUpLayerType.toString: string;
begin
        Exit(Self.name);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPickedUpLayerType, 'org.allbinary.game.layer.pickup.PickedUpLayerType', nil);
  TJava.ClinitRan;
  {AB:END}

end.

