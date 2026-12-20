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
// package org.allbinary.input.motion.button
unit TouchScreenTypesFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchScreenType;

type
  {AB:TYPES}
  TTouchScreenTypesFactory = class(TObject)
  public
    FINGER: TTouchScreenType;
    NOTOUCH: TTouchScreenType;
    STYLUS: TTouchScreenType;
    UNDEFINED: TTouchScreenType;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTouchScreenTypesFactory;
    class function abRead_instance: TTouchScreenTypesFactory; static;
    class property instance: TTouchScreenTypesFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TTouchScreenTypesFactory; static;
  end;

implementation

{AB:CODE}

procedure TTouchScreenTypesFactory.InitFields;
begin
  Self.FINGER := TTouchScreenType.Create('Finger');
  Self.NOTOUCH := TTouchScreenType.Create('No Touch');
  Self.STYLUS := TTouchScreenType.Create('Stylus');
  Self.UNDEFINED := TTouchScreenType.Create('Undefined');
end;
class procedure TTouchScreenTypesFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTouchScreenTypesFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTouchScreenTypesFactory.abRead_instance: TTouchScreenTypesFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TTouchScreenTypesFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TTouchScreenTypesFactory.getInstance: TTouchScreenTypesFactory;
begin
        Exit(TTouchScreenTypesFactory.instance);
end;

function abConstructTTouchScreenTypesFactory: TObject;
begin
  Result := TTouchScreenTypesFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchScreenTypesFactory, 'org.allbinary.input.motion.button.TouchScreenTypesFactory', @abConstructTTouchScreenTypesFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchScreenTypesFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.TouchScreenTypesFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

