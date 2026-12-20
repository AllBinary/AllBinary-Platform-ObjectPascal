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
// package org.allbinary.graphics
unit ScreenCapture;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TScreenCapture = class(TObject)
  public
    constructor Create;
        procedure saveFrame; virtual;
        procedure startRecording; virtual;
        procedure endRecording; virtual;
  end;

implementation

{AB:CODE}

constructor TScreenCapture.Create;
begin
  inherited Create;
end;
    

procedure TScreenCapture.saveFrame;
begin
end;
    

procedure TScreenCapture.startRecording;
begin
end;
    

procedure TScreenCapture.endRecording;
begin
end;

function abConstructTScreenCapture: TObject;
begin
  Result := TScreenCapture.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScreenCapture, 'org.allbinary.graphics.ScreenCapture', @abConstructTScreenCapture);
  TJava.ClinitRan;
  {AB:END}

end.

