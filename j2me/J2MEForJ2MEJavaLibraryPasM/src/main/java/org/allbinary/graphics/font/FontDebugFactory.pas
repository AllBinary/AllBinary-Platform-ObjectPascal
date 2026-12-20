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
// package org.allbinary.graphics.font
unit FontDebugFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Font, Graphics;

type
  {AB:TYPES}
  TFontDebugFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TFontDebugFactory;
    class function abRead_instance: TFontDebugFactory; static;
    class property instance: TFontDebugFactory read abRead_instance;
    constructor Create;
        class function getInstance: TFontDebugFactory; static;
        procedure setFont(font_: TFont; graphics_: TGraphics); virtual;
  end;

implementation

{AB:CODE}
class procedure TFontDebugFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TFontDebugFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TFontDebugFactory.abRead_instance: TFontDebugFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TFontDebugFactory.Create;
begin
  inherited Create;
end;
    

class function TFontDebugFactory.getInstance: TFontDebugFactory;
begin
        Exit(TFontDebugFactory.instance);
end;
    

procedure TFontDebugFactory.setFont(font_: TFont; graphics_: TGraphics);
begin
        graphics_.setFont(font_);
end;

function abConstructTFontDebugFactory: TObject;
begin
  Result := TFontDebugFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFontDebugFactory, 'org.allbinary.graphics.font.FontDebugFactory', @abConstructTFontDebugFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TFontDebugFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.font.FontDebugFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

