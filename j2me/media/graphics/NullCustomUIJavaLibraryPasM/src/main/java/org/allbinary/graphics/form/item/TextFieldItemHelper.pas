// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
unit TextFieldItemHelper;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TTextFieldItemHelper = class(TObject)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TTextFieldItemHelper.Create;
begin
  inherited Create;
end;

function abConstructTTextFieldItemHelper: TObject;
begin
  Result := TTextFieldItemHelper.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTextFieldItemHelper, 'org.allbinary.graphics.form.item.TextFieldItemHelper', @abConstructTTextFieldItemHelper);
  TJava.ClinitRan;
  {AB:END}

end.

