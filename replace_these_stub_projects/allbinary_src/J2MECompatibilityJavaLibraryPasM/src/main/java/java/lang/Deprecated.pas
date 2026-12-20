// Generated Code Do Not Modify
// package java.lang
unit Deprecated;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  // J2SE to J2ME compatibility
  TDeprecated = class(TObject)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TDeprecated.Create;
begin
  inherited Create;
end;

function abConstructTDeprecated: TObject;
begin
  Result := TDeprecated.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDeprecated, 'java.lang.Deprecated', @abConstructTDeprecated);
  TJava.ClinitRan;
  {AB:END}

end.

