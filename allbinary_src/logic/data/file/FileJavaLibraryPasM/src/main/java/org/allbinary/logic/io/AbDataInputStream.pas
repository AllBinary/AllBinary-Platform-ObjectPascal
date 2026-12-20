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
// package org.allbinary.logic.io
unit AbDataInputStream;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAbDataInputStream = class(TDataInputStream)
  public
        constructor Create(out_: TInputStream);
  end;

implementation

{AB:CODE}
    

constructor TAbDataInputStream.Create(out_: TInputStream);
begin
        inherited Create(out_);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAbDataInputStream, 'org.allbinary.logic.io.AbDataInputStream', nil);
  TJava.ClinitRan;
  {AB:END}

end.

