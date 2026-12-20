{

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
unit OpenGLESStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, Graphics;

type
  {AB:TYPES}
  TOpenGLESStrings = class(TObject)
  public
    constructor Create;
        procedure set_(gl: IGL10); virtual;
        procedure initFont(gl: IGL10; width: Integer; height: Integer); virtual;
        procedure update(gl: IGL10; width: Integer; height: Integer); virtual;
        procedure drawChar(gl: IGL10; graphics_: TGraphics; character: WideChar; x: Integer; y: Integer; anchor: Integer); virtual;
        procedure drawChars(gl: IGL10; graphics_: TGraphics; data: TArray<WideChar>; offset: Integer; length: Integer; x: Integer; y: Integer; anchor: Integer); virtual;
        procedure drawString(gl: IGL10; graphics_: TGraphics; string_: string; x: Integer; y: Integer; anchor: Integer); virtual;
        procedure drawSubstring(gl: IGL10; graphics_: TGraphics; string_: string; offset: Integer; len: Integer; x: Integer; y: Integer; anchor: Integer); virtual;
        function charWidth(ch: WideChar): Integer; virtual;
        function charsWidth(ch: TArray<WideChar>; offset: Integer; length: Integer): Integer; virtual;
        function stringWidth(string_: string): Integer; overload; virtual;
        function stringWidth(string_: string; offset: Integer; len: Integer): Integer; overload; virtual;
  end;

implementation
uses
  Font;


{AB:CODE}

constructor TOpenGLESStrings.Create;
begin
  inherited Create;
end;
    

// throws Exception
procedure TOpenGLESStrings.set_(gl: IGL10);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLESStrings.initFont(gl: IGL10; width: Integer; height: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TOpenGLESStrings.update(gl: IGL10; width: Integer; height: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLESStrings.drawChar(gl: IGL10; graphics_: TGraphics; character: WideChar; x: Integer; y: Integer; anchor: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLESStrings.drawChars(gl: IGL10; graphics_: TGraphics; data: TArray<WideChar>; offset: Integer; length: Integer; x: Integer; y: Integer; anchor: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLESStrings.drawString(gl: IGL10; graphics_: TGraphics; string_: string; x: Integer; y: Integer; anchor: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TOpenGLESStrings.drawSubstring(gl: IGL10; graphics_: TGraphics; string_: string; offset: Integer; len: Integer; x: Integer; y: Integer; anchor: Integer);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLESStrings.charWidth(ch: WideChar): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLESStrings.charsWidth(ch: TArray<WideChar>; offset: Integer; length: Integer): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLESStrings.stringWidth(string_: string): Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TOpenGLESStrings.stringWidth(string_: string; offset: Integer; len: Integer): Integer;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTOpenGLESStrings: TObject;
begin
  Result := TOpenGLESStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLESStrings, 'org.allbinary.graphics.opengles.OpenGLESStrings', @abConstructTOpenGLESStrings);
  TJava.ClinitRan;
  {AB:END}

end.

