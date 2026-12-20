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
unit TouchButtonsPaintableFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicColor, Paintable;

type
  {AB:TYPES}
  TTouchButtonsPaintableFactory = class(TObject)
  public
    constructor Create;
        class function getInstance(basicColor_: TBasicColor): TPaintable; static;
  end;

implementation
uses
  TouchButtonsPaintable;


{AB:CODE}

constructor TTouchButtonsPaintableFactory.Create;
begin
  inherited Create;
end;
    

class function TTouchButtonsPaintableFactory.getInstance(basicColor_: TBasicColor): TPaintable;
begin
        Exit(TTouchButtonsPaintable.Create(basicColor_));
end;

function abConstructTTouchButtonsPaintableFactory: TObject;
begin
  Result := TTouchButtonsPaintableFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchButtonsPaintableFactory, 'org.allbinary.input.motion.button.TouchButtonsPaintableFactory', @abConstructTTouchButtonsPaintableFactory);
  TJava.ClinitRan;
  {AB:END}

end.

