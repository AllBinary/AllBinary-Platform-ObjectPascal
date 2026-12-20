{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.thread
unit NullThread;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TNullThread = class(TObject)
  public
    class var NULL_THREAD: TThread;
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TNullThread.Create;
begin
  inherited Create;
end;

function abConstructTNullThread: TObject;
begin
  Result := TNullThread.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullThread, 'org.allbinary.thread.NullThread', @abConstructTNullThread);
  try
  TNullThread.NULL_THREAD := TThread.Create(True);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.NullThread', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

