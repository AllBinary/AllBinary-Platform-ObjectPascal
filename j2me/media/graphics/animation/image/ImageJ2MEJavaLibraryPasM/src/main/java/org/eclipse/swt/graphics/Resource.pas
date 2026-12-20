// Generated Code Do Not Modify
// package org.eclipse.swt.graphics
unit Resource;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TResource = class(TObject)
  public
    constructor Create;
        procedure dispose_; virtual;
        function isDisposed: Boolean; virtual;
  end;

implementation

{AB:CODE}

constructor TResource.Create;
begin
  inherited Create;
end;
    

procedure TResource.dispose_;
begin
end;
    

function TResource.isDisposed: Boolean;
begin
        Exit(False);
end;

function abConstructTResource: TObject;
begin
  Result := TResource.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TResource, 'org.eclipse.swt.graphics.Resource', @abConstructTResource);
  TJava.ClinitRan;
  {AB:END}

end.

