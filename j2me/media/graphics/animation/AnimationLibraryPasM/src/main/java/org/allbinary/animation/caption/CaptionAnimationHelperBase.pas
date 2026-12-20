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
// package org.allbinary.animation.caption
unit CaptionAnimationHelperBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, Animation, BasicColor;

type
  {AB:TYPES}
  TCaptionAnimationHelperBase = class(TAnimation)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_INSTANCE: TCaptionAnimationHelperBase;
    class function abRead_INSTANCE: TCaptionAnimationHelperBase; static;
    class property INSTANCE: TCaptionAnimationHelperBase read abRead_INSTANCE;
    constructor Create;
        function isShowing: Boolean; virtual;
        procedure tick; virtual;
        procedure update(message: string; basicColor_: TBasicColor); virtual;
        procedure paintXY(graphics_: TGraphics; x: Integer; y: Integer); override;
  end;

implementation

{AB:CODE}
class procedure TCaptionAnimationHelperBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_INSTANCE := TCaptionAnimationHelperBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCaptionAnimationHelperBase.abRead_INSTANCE: TCaptionAnimationHelperBase;
begin
  abInitStatics();
  Result := abValue_INSTANCE;
end;


constructor TCaptionAnimationHelperBase.Create;
begin
  inherited Create;
end;
    

function TCaptionAnimationHelperBase.isShowing: Boolean;
begin
        Exit(False);
end;
    

procedure TCaptionAnimationHelperBase.tick;
begin
end;
    

procedure TCaptionAnimationHelperBase.update(message: string; basicColor_: TBasicColor);
begin
end;
    

procedure TCaptionAnimationHelperBase.paintXY(graphics_: TGraphics; x: Integer; y: Integer);
begin
end;

function abConstructTCaptionAnimationHelperBase: TObject;
begin
  Result := TCaptionAnimationHelperBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCaptionAnimationHelperBase, 'org.allbinary.animation.caption.CaptionAnimationHelperBase', @abConstructTCaptionAnimationHelperBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCaptionAnimationHelperBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.caption.CaptionAnimationHelperBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

