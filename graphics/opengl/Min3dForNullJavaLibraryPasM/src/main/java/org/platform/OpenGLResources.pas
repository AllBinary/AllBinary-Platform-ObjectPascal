// Generated Code Do Not Modify
// package org.platform
unit OpenGLResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOpenGLResources = class(TObject)
  public
    class var instance: TOpenGLResources;
    constructor Create;
        class function getInstance: TOpenGLResources; static;
        procedure init; virtual;
        function isExcluded(name: string): Boolean; virtual;
        function getIdentifier(name: string; defType: string; defPackage: string): Integer; virtual;
        function openRawResource(id: Integer): TInputStream; virtual;
        function openRawResourceFromName(resourceName: string): TInputStream; virtual;
        function getResourceAsStream(resourceName: string): TInputStream; virtual;
        function getPackageName: string; virtual;
  end;

implementation

{AB:CODE}

constructor TOpenGLResources.Create;
begin
  inherited Create;
end;
    

class function TOpenGLResources.getInstance: TOpenGLResources;
begin
        Exit(TOpenGLResources.instance);
end;
    

procedure TOpenGLResources.init;
begin
end;
    

function TOpenGLResources.isExcluded(name: string): Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLResources.getIdentifier(name: string; defType: string; defPackage: string): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TOpenGLResources.openRawResource(id: Integer): TInputStream;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TOpenGLResources.openRawResourceFromName(resourceName: string): TInputStream;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TOpenGLResources.getResourceAsStream(resourceName: string): TInputStream;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLResources.getPackageName: string;
begin
        raise SysUtils.Exception.Create('');
end;

initialization
  {AB:INITIALIZATION}
  try
  TOpenGLResources.instance := TOpenGLResources.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.platform.OpenGLResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

