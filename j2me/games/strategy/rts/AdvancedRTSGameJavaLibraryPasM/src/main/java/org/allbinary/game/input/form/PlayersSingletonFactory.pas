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
// package org.allbinary.game.input.form
unit PlayersSingletonFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPlayersSingletonFactory = class(TObject)
  public
    class var total: Integer;
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TPlayersSingletonFactory.Create;
begin
  inherited Create;
end;

function abConstructTPlayersSingletonFactory: TObject;
begin
  Result := TPlayersSingletonFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlayersSingletonFactory, 'org.allbinary.game.input.form.PlayersSingletonFactory', @abConstructTPlayersSingletonFactory);
  try
  
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.form.PlayersSingletonFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

