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
// package org.allbinary.input.motion.button
unit TouchScreenFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchScreenType;

type
  {AB:TYPES}
  TTouchScreenFactory = class(TObject)
  public
    multiTouch: Boolean;
    touch: Boolean;
    touchScreenType: TTouchScreenType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TTouchScreenFactory;
    class function abRead_SINGLETON: TTouchScreenFactory; static;
    class property SINGLETON: TTouchScreenFactory read abRead_SINGLETON;
    procedure InitFields;
        constructor Create;
        class function getInstance: TTouchScreenFactory; static;
        function isMultiTouch: Boolean; virtual;
        procedure setTouch(touch: Boolean); virtual;
        function isTouch: Boolean; virtual;
        function getTouchScreenType: TTouchScreenType; virtual;
  end;

implementation
uses
  TouchScreenTypesFactory;


{AB:CODE}

procedure TTouchScreenFactory.InitFields;
begin
  
  
  Self.touchScreenType := TTouchScreenTypesFactory.getInstance().NOTOUCH;
end;
class procedure TTouchScreenFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TTouchScreenFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTouchScreenFactory.abRead_SINGLETON: TTouchScreenFactory;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TTouchScreenFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TTouchScreenFactory.getInstance: TTouchScreenFactory;
begin
        Exit(TTouchScreenFactory.SINGLETON);
end;
    

function TTouchScreenFactory.isMultiTouch: Boolean;
begin
        Exit(Self.multiTouch);
end;
    

procedure TTouchScreenFactory.setTouch(touch: Boolean);
begin
end;
    

function TTouchScreenFactory.isTouch: Boolean;
begin
        Exit(Self.touch);
end;
    

function TTouchScreenFactory.getTouchScreenType: TTouchScreenType;
begin
        Exit(Self.touchScreenType);
end;

function abConstructTTouchScreenFactory: TObject;
begin
  Result := TTouchScreenFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchScreenFactory, 'org.allbinary.input.motion.button.TouchScreenFactory', @abConstructTTouchScreenFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchScreenFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.TouchScreenFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

