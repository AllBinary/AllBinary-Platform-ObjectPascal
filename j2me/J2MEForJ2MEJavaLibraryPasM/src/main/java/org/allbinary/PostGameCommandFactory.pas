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
// package org.allbinary
unit PostGameCommandFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, MyCanvas;

type
  {AB:TYPES}
  TPostGameCommandFactory = class(TObject)
  public
    class var instance: TPostGameCommandFactory;
    constructor Create;
        class function getInstance: TPostGameCommandFactory; static;
        procedure addCommands(canvas: TMyCanvas); virtual;
  end;

implementation
uses
  MultiPlayerGameFeatureFactory;


{AB:CODE}

constructor TPostGameCommandFactory.Create;
begin
  inherited Create;
end;
    

class function TPostGameCommandFactory.getInstance: TPostGameCommandFactory;
begin
        Exit(TPostGameCommandFactory.instance);
end;
    

procedure TPostGameCommandFactory.addCommands(canvas: TMyCanvas);
begin
        TMultiPlayerGameFeatureFactory.getInstance().addCommands(canvas);
end;

initialization
  {AB:INITIALIZATION}
  try
  TPostGameCommandFactory.instance := TPostGameCommandFactory.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.PostGameCommandFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

