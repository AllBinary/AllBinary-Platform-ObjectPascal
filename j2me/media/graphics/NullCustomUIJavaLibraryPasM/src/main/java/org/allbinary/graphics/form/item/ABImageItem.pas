// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
unit ABImageItem;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TABImageItem = class(TObject)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TABImageItem.Create;
begin
  inherited Create;
end;

function abConstructTABImageItem: TObject;
begin
  Result := TABImageItem.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TABImageItem, 'org.allbinary.graphics.form.item.ImageItem', @abConstructTABImageItem);
  TJava.ClinitRan;
  {AB:END}

end.

