// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
unit ChoiceGroupItem;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TChoiceGroupItem = class(TObject)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TChoiceGroupItem.Create;
begin
  inherited Create;
end;

function abConstructTChoiceGroupItem: TObject;
begin
  Result := TChoiceGroupItem.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TChoiceGroupItem, 'org.allbinary.graphics.form.item.ChoiceGroupItem', @abConstructTChoiceGroupItem);
  TJava.ClinitRan;
  {AB:END}

end.

