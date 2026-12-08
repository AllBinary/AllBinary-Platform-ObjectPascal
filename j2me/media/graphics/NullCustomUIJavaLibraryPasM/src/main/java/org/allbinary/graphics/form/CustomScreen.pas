// Generated Code Do Not Modify
// package org.allbinary.graphics.form
unit CustomScreen;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CustomDisplayable;

type
  {AB:TYPES}
  TCustomScreen = class(TCustomDisplayable)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TCustomScreen.Create;
begin
  inherited Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

