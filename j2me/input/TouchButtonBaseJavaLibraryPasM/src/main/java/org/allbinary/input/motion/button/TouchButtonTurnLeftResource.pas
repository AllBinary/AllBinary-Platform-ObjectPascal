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
// package org.allbinary.input.motion.button
unit TouchButtonTurnLeftResource;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchButtonResource;

type
  {AB:TYPES}
  TTouchButtonTurnLeftResource = class(TTouchButtonResource)
  public
    class var instance: TTouchButtonResource;
        class function getInstance: TTouchButtonResource; static;
        constructor Create;
  end;

implementation

{AB:CODE}
    

class function TTouchButtonTurnLeftResource.getInstance: TTouchButtonResource;
begin
        Exit(TTouchButtonTurnLeftResource.instance);
end;
    

constructor TTouchButtonTurnLeftResource.Create;
begin
        inherited Create('/touch_button_turn_left_arrow_64_by_64.png', '/touch_button_turn_left_arrow_hint_64_by_64.png');
end;

initialization
  {AB:INITIALIZATION}
  try
  TTouchButtonTurnLeftResource.instance := TTouchButtonTurnLeftResource.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.TouchButtonTurnLeftResource', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

