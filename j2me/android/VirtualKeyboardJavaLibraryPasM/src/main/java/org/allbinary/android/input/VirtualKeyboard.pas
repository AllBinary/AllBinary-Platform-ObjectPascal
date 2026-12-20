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
// package org.allbinary.android.input
unit VirtualKeyboard;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, VirtualKeyboardEvent, AllBinaryEventObject;

type
  {AB:TYPES}
  TVirtualKeyboard = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_VIRTUAL_KEYBOARD: TVirtualKeyboard;
    class function abRead_NULL_VIRTUAL_KEYBOARD: TVirtualKeyboard; static;
    class property NULL_VIRTUAL_KEYBOARD: TVirtualKeyboard read abRead_NULL_VIRTUAL_KEYBOARD;
    constructor Create;
        procedure onEvent(eventObject: TAllBinaryEventObject); virtual;
        procedure onVirtualKeyboardEvent(virtualKeyboardEvent_: TVirtualKeyboardEvent); virtual;
        procedure forceHide; virtual;
        procedure hide; virtual;
  end;

implementation
uses
  ForcedLogUtil, EventStrings;


{AB:CODE}
class procedure TVirtualKeyboard.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_VIRTUAL_KEYBOARD := TVirtualKeyboard.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TVirtualKeyboard.abRead_NULL_VIRTUAL_KEYBOARD: TVirtualKeyboard;
begin
  abInitStatics();
  Result := abValue_NULL_VIRTUAL_KEYBOARD;
end;


constructor TVirtualKeyboard.Create;
begin
  inherited Create;
end;
    

procedure TVirtualKeyboard.onEvent(eventObject: TAllBinaryEventObject);
begin
        TForcedLogUtil.log(TEventStrings.getInstance().PERFORMANCE_MESSAGE, TJava.Box(Self));
end;
    

procedure TVirtualKeyboard.onVirtualKeyboardEvent(virtualKeyboardEvent_: TVirtualKeyboardEvent);
begin
end;
    

procedure TVirtualKeyboard.forceHide;
begin
end;
    

procedure TVirtualKeyboard.hide;
begin
end;

function abConstructTVirtualKeyboard: TObject;
begin
  Result := TVirtualKeyboard.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TVirtualKeyboard, 'org.allbinary.android.input.VirtualKeyboard', @abConstructTVirtualKeyboard);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TVirtualKeyboard.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.android.input.VirtualKeyboard', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

