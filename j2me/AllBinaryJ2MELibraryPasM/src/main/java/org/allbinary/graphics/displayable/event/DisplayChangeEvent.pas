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
// package org.allbinary.graphics.displayable.event
unit DisplayChangeEvent;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryEventObject;

type
  {AB:TYPES}
  TDisplayChangeEvent = class(TAllBinaryEventObject)
  public
        constructor Create(anyType: TObject);
  end;

implementation

{AB:CODE}
    

constructor TDisplayChangeEvent.Create(anyType: TObject);
begin
        inherited Create(anyType);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDisplayChangeEvent, 'org.allbinary.graphics.displayable.event.DisplayChangeEvent', nil);
  TJava.ClinitRan;
  {AB:END}

end.

