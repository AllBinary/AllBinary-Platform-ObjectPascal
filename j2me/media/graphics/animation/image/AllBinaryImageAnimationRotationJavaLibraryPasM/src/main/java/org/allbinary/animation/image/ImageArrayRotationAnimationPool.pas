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
unit ImageArrayRotationAnimationPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayListResetablePool, CacheableInterface, CacheableInterfaceFactoryInterface, PoolInterface;

type
  {AB:TYPES}
  TImageArrayRotationAnimationPool = class(TBasicArrayListResetablePool)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_IMAGE_ROTATION_ANIMATION_POOL: IPoolInterface;
    class function abRead_IMAGE_ROTATION_ANIMATION_POOL: IPoolInterface; static;
    class property IMAGE_ROTATION_ANIMATION_POOL: IPoolInterface read abRead_IMAGE_ROTATION_ANIMATION_POOL write abValue_IMAGE_ROTATION_ANIMATION_POOL;
        constructor Create(cacheableInterfaceFactoryInterface_: ICacheableInterfaceFactoryInterface);
        class function getInstance: IPoolInterface; static;
        function remove(key: TObject): ICacheableInterface; override;
  end;

implementation
uses
  ImageArrayRotationAnimationCacheableInterfaceFactory, ImageArrayRotationAnimationInfo, ImageArrayRotationAnimationCacheable;


{AB:CODE}
class procedure TImageArrayRotationAnimationPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_IMAGE_ROTATION_ANIMATION_POOL := TImageArrayRotationAnimationPool.Create(TImageArrayRotationAnimationCacheableInterfaceFactory.Create());
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TImageArrayRotationAnimationPool.abRead_IMAGE_ROTATION_ANIMATION_POOL: IPoolInterface;
begin
  abInitStatics();
  Result := abValue_IMAGE_ROTATION_ANIMATION_POOL;
end;

    

constructor TImageArrayRotationAnimationPool.Create(cacheableInterfaceFactoryInterface_: ICacheableInterfaceFactoryInterface);
begin
        inherited Create(cacheableInterfaceFactoryInterface_);
end;
    

class function TImageArrayRotationAnimationPool.getInstance: IPoolInterface;
begin
        Exit(TImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL);
end;
    

// throws Exception
function TImageArrayRotationAnimationPool.remove(key: TObject): ICacheableInterface;
var
  cacheableInterface_: ICacheableInterface;
  allBinaryImageRotationAnimationInfo: TImageArrayRotationAnimationInfo;
  imageArrayRotationAnimationCacheable_: TImageArrayRotationAnimationCacheable;
begin
        cacheableInterface_ := inherited remove(key);
        allBinaryImageRotationAnimationInfo := TImageArrayRotationAnimationInfo(TJava.ToObject(key));
        imageArrayRotationAnimationCacheable_ := (TImageArrayRotationAnimationCacheable(TJava.ToObject(cacheableInterface_)));
        imageArrayRotationAnimationCacheable_.setImageArray(allBinaryImageRotationAnimationInfo.getImageArray());
        Exit(cacheableInterface_);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageArrayRotationAnimationPool, 'org.allbinary.animation.image.ImageArrayRotationAnimationPool', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TImageArrayRotationAnimationPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.image.ImageArrayRotationAnimationPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

