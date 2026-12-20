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
// package org.allbinary.animation.image
unit ImageAnimationSingletonInterfaceFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Animation, SingletonAnimationInterfaceFactory;

type
  {AB:TYPES}
  TImageAnimationSingletonInterfaceFactory = class(TSingletonAnimationInterfaceFactory)
  public
        constructor Create(animationInterface: TAnimation; width: Integer; height: Integer);
  end;

implementation
uses
  ImageAnimation, AnimationBehavior, AnimationFrameToImageUtil;


{AB:CODE}
    

constructor TImageAnimationSingletonInterfaceFactory.Create(animationInterface: TAnimation; width: Integer; height: Integer);
begin
        inherited Create(TImageAnimation.Create(TAnimationFrameToImageUtil.getInstance().getInstanceWH(width, height, animationInterface), TAnimationBehavior.getInstance()));
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageAnimationSingletonInterfaceFactory, 'org.allbinary.animation.image.ImageAnimationSingletonInterfaceFactory', nil);
  TJava.ClinitRan;
  {AB:END}

end.

