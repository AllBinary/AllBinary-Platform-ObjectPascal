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
// package org.allbinary.game.behavior.topview
unit InitialJumpBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TInitialJumpBehavior = class(TObject)
  public
    constructor Create;
        procedure process; virtual;
  end;

implementation

{AB:CODE}

constructor TInitialJumpBehavior.Create;
begin
  inherited Create;
end;
    

procedure TInitialJumpBehavior.process;
begin
end;

function abConstructTInitialJumpBehavior: TObject;
begin
  Result := TInitialJumpBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TInitialJumpBehavior, 'org.allbinary.game.behavior.topview.InitialJumpBehavior', @abConstructTInitialJumpBehavior);
  TJava.ClinitRan;
  {AB:END}

end.

