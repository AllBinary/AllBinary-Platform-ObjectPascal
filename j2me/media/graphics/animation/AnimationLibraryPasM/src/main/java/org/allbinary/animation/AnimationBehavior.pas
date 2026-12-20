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
// package org.allbinary.animation
unit AnimationBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAnimationBehavior = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAnimationBehavior;
    class function abRead_instance: TAnimationBehavior; static;
    class property instance: TAnimationBehavior read abRead_instance;
    constructor Create;
        class function getInstance: TAnimationBehavior; static;
        procedure reset; virtual;
  end;

implementation

{AB:CODE}
class procedure TAnimationBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAnimationBehavior.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAnimationBehavior.abRead_instance: TAnimationBehavior;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAnimationBehavior.Create;
begin
  inherited Create;
end;
    

class function TAnimationBehavior.getInstance: TAnimationBehavior;
begin
        Exit(TAnimationBehavior.instance);
end;
    

procedure TAnimationBehavior.reset;
begin
end;

function abConstructTAnimationBehavior: TObject;
begin
  Result := TAnimationBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAnimationBehavior, 'org.allbinary.animation.AnimationBehavior', @abConstructTAnimationBehavior);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAnimationBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.AnimationBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

