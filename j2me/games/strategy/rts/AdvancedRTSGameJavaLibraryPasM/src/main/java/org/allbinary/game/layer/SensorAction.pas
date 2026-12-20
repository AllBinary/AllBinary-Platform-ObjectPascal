{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit SensorAction;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TSensorAction = class(TObject)
  public
    name: string;
    procedure InitFields;
        constructor Create(name: string);
  end;

implementation

{AB:CODE}

procedure TSensorAction.InitFields;
begin
  
end;
    

constructor TSensorAction.Create(name: string);
begin
    inherited Create;
    InitFields;
        Self.name := name;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSensorAction, 'org.allbinary.game.layer.SensorAction', nil);
  TJava.ClinitRan;
  {AB:END}

end.

