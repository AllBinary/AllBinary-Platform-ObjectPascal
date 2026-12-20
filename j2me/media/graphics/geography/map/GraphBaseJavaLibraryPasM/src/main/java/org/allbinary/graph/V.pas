// Generated Code Do Not Modify
// package org.allbinary.graph
unit V;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TV = class(TObject)
  public
    constructor Create;
        function getId: Integer; virtual;
  end;

implementation

{AB:CODE}

constructor TV.Create;
begin
  inherited Create;
end;
    

function TV.getId: Integer;
begin
        Exit(0);
end;

function abConstructTV: TObject;
begin
  Result := TV.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TV, 'org.allbinary.graph.V', @abConstructTV);
  TJava.ClinitRan;
  {AB:END}

end.

