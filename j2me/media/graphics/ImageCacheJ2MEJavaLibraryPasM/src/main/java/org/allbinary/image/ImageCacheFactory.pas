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
// package org.allbinary.image
unit ImageCacheFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ImageCache;

type
  {AB:TYPES}
  TImageCacheFactory = class(TObject)
  public
    class var IMAGE_CACHE: TImageCache;
    constructor Create;
        class function getInstance: TImageCache; static;
        class procedure init; static;
  end;

implementation

{AB:CODE}

constructor TImageCacheFactory.Create;
begin
  inherited Create;
end;
    

class function TImageCacheFactory.getInstance: TImageCache;
begin
        Exit(TImageCacheFactory.IMAGE_CACHE);
end;
    

class procedure TImageCacheFactory.init;
begin
end;

function abConstructTImageCacheFactory: TObject;
begin
  Result := TImageCacheFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageCacheFactory, 'org.allbinary.image.ImageCacheFactory', @abConstructTImageCacheFactory);
  try
  TImageCacheFactory.IMAGE_CACHE := TImageCache.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.ImageCacheFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

