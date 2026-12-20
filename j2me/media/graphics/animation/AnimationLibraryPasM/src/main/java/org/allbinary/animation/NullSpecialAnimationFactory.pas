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
// package org.allbinary.animation
unit NullSpecialAnimationFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ScaleProperties, Animation, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, BasicAnimationInterfaceFactoryInterface;

type
  {AB:TYPES}
  TNullSpecialAnimationFactory = class(TInterfacedObject, IAnimationInterfaceFactoryInterface, IProceduralAnimationInterfaceFactoryInterface, IBasicAnimationInterfaceFactoryInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_SPECIAL_ANIMATION_FACTORY: TNullSpecialAnimationFactory;
    class function abRead_NULL_SPECIAL_ANIMATION_FACTORY: TNullSpecialAnimationFactory; static;
    class property NULL_SPECIAL_ANIMATION_FACTORY: TNullSpecialAnimationFactory read abRead_NULL_SPECIAL_ANIMATION_FACTORY write abValue_NULL_SPECIAL_ANIMATION_FACTORY;
    function JavaObject: TObject;
        constructor Create;
        class function getFactoryInstance: TNullSpecialAnimationFactory; static;
        function getInstance(instanceId: Integer): TAnimation; virtual;
        function getInstanceAnimation(animationInterface: TAnimation): TAnimation; virtual;
        procedure setInitialScale(scaleProperties_: TScaleProperties); virtual;
  end;

implementation
uses
  SpecialAnimation;


{AB:CODE}
class procedure TNullSpecialAnimationFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_SPECIAL_ANIMATION_FACTORY := TNullSpecialAnimationFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullSpecialAnimationFactory.abRead_NULL_SPECIAL_ANIMATION_FACTORY: TNullSpecialAnimationFactory;
begin
  abInitStatics();
  Result := abValue_NULL_SPECIAL_ANIMATION_FACTORY;
end;


function TNullSpecialAnimationFactory.JavaObject: TObject;
begin
  Result := Self;
end;
    

constructor TNullSpecialAnimationFactory.Create;
begin
    inherited Create;
end;
    

class function TNullSpecialAnimationFactory.getFactoryInstance: TNullSpecialAnimationFactory;
begin
        Exit(TNullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY);
end;
    

// throws Exception
function TNullSpecialAnimationFactory.getInstance(instanceId: Integer): TAnimation;
begin
        Exit(TSpecialAnimation.getInstance());
end;
    

// throws Exception
function TNullSpecialAnimationFactory.getInstanceAnimation(animationInterface: TAnimation): TAnimation;
begin
        Exit(TSpecialAnimation.getInstance());
end;
    

procedure TNullSpecialAnimationFactory.setInitialScale(scaleProperties_: TScaleProperties);
begin
end;

function abConstructTNullSpecialAnimationFactory: TObject;
begin
  Result := TNullSpecialAnimationFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullSpecialAnimationFactory, 'org.allbinary.animation.NullSpecialAnimationFactory', @abConstructTNullSpecialAnimationFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullSpecialAnimationFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.NullSpecialAnimationFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

