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
// package org.allbinary.platform.graphics
unit PlatformBitmapBaseFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, PlatformBitmapBase;

type
  {AB:TYPES}
  TPlatformBitmapBaseFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PLATFORM_BITMAP_BASE_FACTORY: TPlatformBitmapBaseFactory;
    class function abRead_NULL_PLATFORM_BITMAP_BASE_FACTORY: TPlatformBitmapBaseFactory; static;
    class property NULL_PLATFORM_BITMAP_BASE_FACTORY: TPlatformBitmapBaseFactory read abRead_NULL_PLATFORM_BITMAP_BASE_FACTORY;
    constructor Create;
        function createBitmap(image_: TImage): TPlatformBitmapBase; virtual;
  end;

implementation

{AB:CODE}
class procedure TPlatformBitmapBaseFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PLATFORM_BITMAP_BASE_FACTORY := TPlatformBitmapBaseFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlatformBitmapBaseFactory.abRead_NULL_PLATFORM_BITMAP_BASE_FACTORY: TPlatformBitmapBaseFactory;
begin
  abInitStatics();
  Result := abValue_NULL_PLATFORM_BITMAP_BASE_FACTORY;
end;


constructor TPlatformBitmapBaseFactory.Create;
begin
  inherited Create;
end;
    

function TPlatformBitmapBaseFactory.createBitmap(image_: TImage): TPlatformBitmapBase;
begin
        Exit(TPlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE);
end;

function abConstructTPlatformBitmapBaseFactory: TObject;
begin
  Result := TPlatformBitmapBaseFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlatformBitmapBaseFactory, 'org.allbinary.platform.graphics.PlatformBitmapBaseFactory', @abConstructTPlatformBitmapBaseFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlatformBitmapBaseFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.platform.graphics.PlatformBitmapBaseFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

