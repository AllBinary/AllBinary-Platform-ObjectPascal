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
// package org.allbinary.thread
unit BaseImageLoadingProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBaseImageLoadingProcessor = class(TObject)
  public
    class var instance: TBaseImageLoadingProcessor;
    constructor Create;
        class function getInstance: TBaseImageLoadingProcessor; static;
        procedure runTask; virtual;
  end;

implementation

{AB:CODE}

constructor TBaseImageLoadingProcessor.Create;
begin
  inherited Create;
end;
    

class function TBaseImageLoadingProcessor.getInstance: TBaseImageLoadingProcessor;
begin
        Exit(TBaseImageLoadingProcessor.instance);
end;
    

procedure TBaseImageLoadingProcessor.runTask;
begin
end;

initialization
  {AB:INITIALIZATION}
  try
  TBaseImageLoadingProcessor.instance := TBaseImageLoadingProcessor.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.BaseImageLoadingProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

