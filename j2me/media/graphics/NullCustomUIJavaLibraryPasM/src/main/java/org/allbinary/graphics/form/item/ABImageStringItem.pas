// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
unit ABImageStringItem;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TABImageStringItem = class(TObject)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TABImageStringItem.Create;
begin
  inherited Create;
end;

function abConstructTABImageStringItem: TObject;
begin
  Result := TABImageStringItem.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TABImageStringItem, 'org.allbinary.graphics.form.item.ABImageStringItem', @abConstructTABImageStringItem);
  TJava.ClinitRan;
  {AB:END}

end.

