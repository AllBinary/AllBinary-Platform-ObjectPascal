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
// package org.allbinary.media.audio
unit NullJ2SEControl;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, JavaxSoundSampled;

type
  {AB:TYPES}
  TNullJ2SEControl = class(TControl)
  public
        constructor Create(type_: TType);
  end;

implementation

{AB:CODE}
    

constructor TNullJ2SEControl.Create(type_: TType);
begin
        inherited Create(type_);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullJ2SEControl, 'org.allbinary.media.audio.NullJ2SEControl', nil);
  TJava.ClinitRan;
  {AB:END}

end.

