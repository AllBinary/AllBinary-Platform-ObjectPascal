{
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.animation
unit ShapeType;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TShapeType = class(TObject)
  public
    name: string;
    procedure InitFields;
        constructor Create(name: string);
        function getName: string; virtual;
  end;

implementation

{AB:CODE}

procedure TShapeType.InitFields;
begin
  
end;
    

constructor TShapeType.Create(name: string);
begin
    inherited Create;
    InitFields;
        Self.name := name;
end;
    

function TShapeType.getName: string;
begin
        Exit(Self.name);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TShapeType, 'org.allbinary.animation.ShapeType', nil);
  TJava.ClinitRan;
  {AB:END}

end.

