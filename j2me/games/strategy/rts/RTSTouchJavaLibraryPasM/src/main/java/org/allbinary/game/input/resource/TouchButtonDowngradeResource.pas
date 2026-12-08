{
 
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input.resource
unit TouchButtonDowngradeResource;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchButtonResource;

type
  {AB:TYPES}
  TTouchButtonDowngradeResource = class(TTouchButtonResource)
  public
    class var instance: TTouchButtonResource;
        class function getInstance: TTouchButtonResource; static;
        constructor Create;
  end;

implementation
uses
  TouchButtonBlankResource;


{AB:CODE}
    

class function TTouchButtonDowngradeResource.getInstance: TTouchButtonResource;
begin
        Exit(TTouchButtonDowngradeResource.instance);
end;
    

constructor TTouchButtonDowngradeResource.Create;
begin
        inherited Create('/touch_button_downgrade_64_by_64.png', '/touch_button_downgrade_hint_64_by_64.png');
end;

initialization
  {AB:INITIALIZATION}
  try
  TTouchButtonDowngradeResource.instance := TTouchButtonDowngradeResource.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.resource.TouchButtonDowngradeResource', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

