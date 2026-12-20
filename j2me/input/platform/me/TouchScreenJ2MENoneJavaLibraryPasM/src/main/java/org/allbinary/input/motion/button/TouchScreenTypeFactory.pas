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
unit TouchScreenTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TTouchScreenTypeFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTouchScreenTypeFactory;
    class function abRead_instance: TTouchScreenTypeFactory; static;
    class property instance: TTouchScreenTypeFactory read abRead_instance;
        class function getInstance: TTouchScreenTypeFactory; static;
        constructor Create;
  end;

implementation
uses
  TouchScreenFactory;


{AB:CODE}
class procedure TTouchScreenTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTouchScreenTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTouchScreenTypeFactory.abRead_instance: TTouchScreenTypeFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TTouchScreenTypeFactory.getInstance: TTouchScreenTypeFactory;
begin
        Exit(TTouchScreenTypeFactory.instance);
end;
    

constructor TTouchScreenTypeFactory.Create;
var
  touchScreenFactory_: TTouchScreenFactory;
begin
    inherited Create;
        touchScreenFactory_ := TTouchScreenFactory.getInstance();
        touchScreenFactory_.setTouch(False);
end;

function abConstructTTouchScreenTypeFactory: TObject;
begin
  Result := TTouchScreenTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchScreenTypeFactory, 'org.allbinary.input.motion.button.TouchScreenTypeFactory', @abConstructTTouchScreenTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchScreenTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.TouchScreenTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

