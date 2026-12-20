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
// package org.allbinary.game.collision
unit CollisionType;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TCollisionType = class(TObject)
  public
    name: string;
    procedure InitFields;
        constructor Create(name: string);
        function toString: string; override;
  end;

implementation

{AB:CODE}

procedure TCollisionType.InitFields;
begin
  
end;
    

constructor TCollisionType.Create(name: string);
begin
    inherited Create;
    InitFields;
        Self.name := name;
end;
    

function TCollisionType.toString: string;
begin
        Exit(Self.name);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCollisionType, 'org.allbinary.game.collision.CollisionType', nil);
  TJava.ClinitRan;
  {AB:END}

end.

