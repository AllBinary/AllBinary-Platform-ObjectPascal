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
// package org.allbinary.animation.transition.shake
unit NoShakeAnimationListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ShakeAnimationListener;

type
  {AB:TYPES}
  TNoShakeAnimationListener = class(TShakeAnimationListener)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NO_SHAKE_ANIMATION_LISTENER: TShakeAnimationListener;
    class function abRead_NO_SHAKE_ANIMATION_LISTENER: TShakeAnimationListener; static;
    class property NO_SHAKE_ANIMATION_LISTENER: TShakeAnimationListener read abRead_NO_SHAKE_ANIMATION_LISTENER;
    constructor Create;
  end;

implementation

{AB:CODE}
class procedure TNoShakeAnimationListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NO_SHAKE_ANIMATION_LISTENER := TNoShakeAnimationListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoShakeAnimationListener.abRead_NO_SHAKE_ANIMATION_LISTENER: TShakeAnimationListener;
begin
  abInitStatics();
  Result := abValue_NO_SHAKE_ANIMATION_LISTENER;
end;


constructor TNoShakeAnimationListener.Create;
begin
  inherited Create;
end;

function abConstructTNoShakeAnimationListener: TObject;
begin
  Result := TNoShakeAnimationListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoShakeAnimationListener, 'org.allbinary.animation.transition.shake.NoShakeAnimationListener', @abConstructTNoShakeAnimationListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoShakeAnimationListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.transition.shake.NoShakeAnimationListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

