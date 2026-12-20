// Generated Code Do Not Modify
// package org.allbinary.graphics.form
unit CustomDisplayable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TCustomDisplayable = class(TObject)
  public
    constructor Create;
        procedure setTitle(title: string); virtual;
  end;

implementation

{AB:CODE}

constructor TCustomDisplayable.Create;
begin
  inherited Create;
end;
    

procedure TCustomDisplayable.setTitle(title: string);
begin
end;

function abConstructTCustomDisplayable: TObject;
begin
  Result := TCustomDisplayable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCustomDisplayable, 'org.allbinary.graphics.form.CustomDisplayable', @abConstructTCustomDisplayable);
  TJava.ClinitRan;
  {AB:END}

end.

