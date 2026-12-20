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
unit BasicTouchButtonCellPositionFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBasicTouchButtonCellPositionFactory = class(TObject)
  public
        constructor Create;
        class procedure init; static;
  end;

implementation

{AB:CODE}
    

constructor TBasicTouchButtonCellPositionFactory.Create;
begin
    inherited Create;
end;
    

class procedure TBasicTouchButtonCellPositionFactory.init;
begin
end;

function abConstructTBasicTouchButtonCellPositionFactory: TObject;
begin
  Result := TBasicTouchButtonCellPositionFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicTouchButtonCellPositionFactory, 'org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory', @abConstructTBasicTouchButtonCellPositionFactory);
  TJava.ClinitRan;
  {AB:END}

end.

