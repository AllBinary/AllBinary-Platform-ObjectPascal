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
// package org.allbinary.input.event
unit VirtualKeyboardEvent;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject;

type
  {AB:TYPES}
  TVirtualKeyboardEvent = class(TAllBinaryEventObject)
  public
        constructor Create(anyType: TObject);
  end;

implementation

{AB:CODE}
    

constructor TVirtualKeyboardEvent.Create(anyType: TObject);
begin
        inherited Create(anyType);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TVirtualKeyboardEvent, 'org.allbinary.input.event.VirtualKeyboardEvent', nil);
  TJava.ClinitRan;
  {AB:END}

end.

