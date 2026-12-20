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
// package org.allbinary.game.ag.ai
unit ThrustAIVisitorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ThrustAIVisitor;

type
  {AB:TYPES}
  TThrustAIVisitorFactory = class(TObject)
  public
    class var instance: TThrustAIVisitor;
    constructor Create;
        class function getInstance: TThrustAIVisitor; static;
  end;

implementation

{AB:CODE}

constructor TThrustAIVisitorFactory.Create;
begin
  inherited Create;
end;
    

class function TThrustAIVisitorFactory.getInstance: TThrustAIVisitor;
begin
        Exit(TThrustAIVisitorFactory.instance);
end;

function abConstructTThrustAIVisitorFactory: TObject;
begin
  Result := TThrustAIVisitorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TThrustAIVisitorFactory, 'org.allbinary.game.ag.ai.ThrustAIVisitorFactory', @abConstructTThrustAIVisitorFactory);
  try
  TThrustAIVisitorFactory.instance := TThrustAIVisitor.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.ag.ai.ThrustAIVisitorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

