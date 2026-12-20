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
// package org.allbinary.graphics.paint
unit ProcessPaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Paintable;

type
  {AB:TYPES}
  TProcessPaintable = class(TPaintable)
  public
    constructor Create;
        procedure process; virtual;
  end;

implementation

{AB:CODE}

constructor TProcessPaintable.Create;
begin
  inherited Create;
end;
    

procedure TProcessPaintable.process;
begin
end;

function abConstructTProcessPaintable: TObject;
begin
  Result := TProcessPaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TProcessPaintable, 'org.allbinary.graphics.paint.ProcessPaintable', @abConstructTProcessPaintable);
  TJava.ClinitRan;
  {AB:END}

end.

