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
unit StatePaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, StateControlledInterface, Paintable;

type
  {AB:TYPES}
  TStatePaintable = class(TPaintable, IStateControlledInterface)
  public
    function JavaObject: TObject;
        constructor Create;
        procedure setState(state: Integer); virtual;
  end;

implementation

{AB:CODE}

function TStatePaintable.JavaObject: TObject;
begin
  Result := Self;
end;
    

constructor TStatePaintable.Create;
begin
    inherited Create;
end;
    

procedure TStatePaintable.setState(state: Integer);
begin
end;

function abConstructTStatePaintable: TObject;
begin
  Result := TStatePaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TStatePaintable, 'org.allbinary.graphics.paint.StatePaintable', @abConstructTStatePaintable);
  TJava.ClinitRan;
  {AB:END}

end.

