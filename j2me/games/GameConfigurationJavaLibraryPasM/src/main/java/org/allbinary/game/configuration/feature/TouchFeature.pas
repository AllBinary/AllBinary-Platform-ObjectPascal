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
// package org.allbinary.game.configuration.feature
unit TouchFeature;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Feature;

type
  {AB:TYPES}
  TTouchFeature = class(TFeature)
  public
        constructor Create(name: string);
  end;

implementation

{AB:CODE}
    

constructor TTouchFeature.Create(name: string);
begin
        inherited Create(name);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchFeature, 'org.allbinary.game.configuration.feature.TouchFeature', nil);
  TJava.ClinitRan;
  {AB:END}

end.

