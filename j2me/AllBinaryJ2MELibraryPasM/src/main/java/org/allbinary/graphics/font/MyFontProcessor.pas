{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.font
unit MyFontProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Font, Graphics;

type
  {AB:TYPES}
  TMyFontProcessor = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMyFontProcessor;
    class function abRead_instance: TMyFontProcessor; static;
    class property instance: TMyFontProcessor read abRead_instance;
    constructor Create;
        class function defaultCharWidth(font_: TFont): Integer; static;
        class function defaultStringWidth(font_: TFont; size: Integer): Integer; static;
        class function getInstance: TMyFontProcessor; static;
        procedure process(graphics_: TGraphics); virtual;
  end;

implementation

{AB:CODE}
class procedure TMyFontProcessor.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMyFontProcessor.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMyFontProcessor.abRead_instance: TMyFontProcessor;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TMyFontProcessor.Create;
begin
  inherited Create;
end;
    

class function TMyFontProcessor.defaultCharWidth(font_: TFont): Integer;
begin
        Exit(font_.charWidth('C'));
end;
    

class function TMyFontProcessor.defaultStringWidth(font_: TFont; size: Integer): Integer;
begin
        Exit((TMyFontProcessor.defaultCharWidth(font_)) * (size));
end;
    

class function TMyFontProcessor.getInstance: TMyFontProcessor;
begin
        Exit(TMyFontProcessor.instance);
end;
    

procedure TMyFontProcessor.process(graphics_: TGraphics);
begin
end;

function abConstructTMyFontProcessor: TObject;
begin
  Result := TMyFontProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMyFontProcessor, 'org.allbinary.graphics.font.MyFontProcessor', @abConstructTMyFontProcessor);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMyFontProcessor.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.font.MyFontProcessor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

