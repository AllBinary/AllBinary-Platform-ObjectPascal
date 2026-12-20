{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
unit FullScreenPaintableFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Paintable;

type
  {AB:TYPES}
  TFullScreenPaintableFactory = class(TObject)
  public
    paintable: TPaintable;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TFullScreenPaintableFactory;
    class function abRead_instance: TFullScreenPaintableFactory; static;
    class property instance: TFullScreenPaintableFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TFullScreenPaintableFactory; static;
  end;

implementation
uses
  FullScreenPaintable;


{AB:CODE}

procedure TFullScreenPaintableFactory.InitFields;
begin
  Self.paintable := TFullScreenPaintable.getInstance();
end;
class procedure TFullScreenPaintableFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TFullScreenPaintableFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TFullScreenPaintableFactory.abRead_instance: TFullScreenPaintableFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TFullScreenPaintableFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TFullScreenPaintableFactory.getInstance: TFullScreenPaintableFactory;
begin
        Exit(TFullScreenPaintableFactory.instance);
end;

function abConstructTFullScreenPaintableFactory: TObject;
begin
  Result := TFullScreenPaintableFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFullScreenPaintableFactory, 'org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory', @abConstructTFullScreenPaintableFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TFullScreenPaintableFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

