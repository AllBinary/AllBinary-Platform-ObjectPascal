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
unit TouchButtonsBuilderFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BaseTouchInput;

type
  {AB:TYPES}
  TTouchButtonsBuilderFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NO_TOUCH_BUTTON_BUILDER_FACTORY: TTouchButtonsBuilderFactory;
    class function abRead_NO_TOUCH_BUTTON_BUILDER_FACTORY: TTouchButtonsBuilderFactory; static;
    class property NO_TOUCH_BUTTON_BUILDER_FACTORY: TTouchButtonsBuilderFactory read abRead_NO_TOUCH_BUTTON_BUILDER_FACTORY;
    constructor Create;
        function getInstance: TBaseTouchInput; virtual;
  end;

implementation
uses
  NoButtonsTouchInputFactory;


{AB:CODE}
class procedure TTouchButtonsBuilderFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NO_TOUCH_BUTTON_BUILDER_FACTORY := TTouchButtonsBuilderFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTouchButtonsBuilderFactory.abRead_NO_TOUCH_BUTTON_BUILDER_FACTORY: TTouchButtonsBuilderFactory;
begin
  abInitStatics();
  Result := abValue_NO_TOUCH_BUTTON_BUILDER_FACTORY;
end;


constructor TTouchButtonsBuilderFactory.Create;
begin
  inherited Create;
end;
    

function TTouchButtonsBuilderFactory.getInstance: TBaseTouchInput;
begin
        Exit(TNoButtonsTouchInputFactory.getInstance());
end;

function abConstructTTouchButtonsBuilderFactory: TObject;
begin
  Result := TTouchButtonsBuilderFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchButtonsBuilderFactory, 'org.allbinary.input.motion.button.TouchButtonsBuilderFactory', @abConstructTTouchButtonsBuilderFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchButtonsBuilderFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.TouchButtonsBuilderFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

