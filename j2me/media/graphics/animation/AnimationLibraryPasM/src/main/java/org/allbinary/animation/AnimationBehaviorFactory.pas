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
unit AnimationBehaviorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AnimationBehavior;

type
  {AB:TYPES}
  TAnimationBehaviorFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAnimationBehaviorFactory;
    class function abRead_instance: TAnimationBehaviorFactory; static;
    class property instance: TAnimationBehaviorFactory read abRead_instance;
    constructor Create;
        class function getInstance: TAnimationBehaviorFactory; static;
        function getOrCreateInstance: TAnimationBehavior; virtual;
  end;

implementation

{AB:CODE}
class procedure TAnimationBehaviorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAnimationBehaviorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAnimationBehaviorFactory.abRead_instance: TAnimationBehaviorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAnimationBehaviorFactory.Create;
begin
  inherited Create;
end;
    

class function TAnimationBehaviorFactory.getInstance: TAnimationBehaviorFactory;
begin
        Exit(TAnimationBehaviorFactory.instance);
end;
    

function TAnimationBehaviorFactory.getOrCreateInstance: TAnimationBehavior;
begin
        Exit(TAnimationBehavior.getInstance());
end;

function abConstructTAnimationBehaviorFactory: TObject;
begin
  Result := TAnimationBehaviorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAnimationBehaviorFactory, 'org.allbinary.animation.AnimationBehaviorFactory', @abConstructTAnimationBehaviorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAnimationBehaviorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.AnimationBehaviorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

