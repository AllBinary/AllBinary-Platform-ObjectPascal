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
unit PlatformBitmapBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, BasicColor;

type
  {AB:TYPES}
  TPlatformBitmapBase = class(TObject)
  public
    alpha: Integer;
    basicColor: TBasicColor;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PLATFORM_BITMAP_BASE: TPlatformBitmapBase;
    class function abRead_NULL_PLATFORM_BITMAP_BASE: TPlatformBitmapBase; static;
    class property NULL_PLATFORM_BITMAP_BASE: TPlatformBitmapBase read abRead_NULL_PLATFORM_BITMAP_BASE;
    procedure InitFields;
    constructor Create;
        function getWidth: Integer; virtual;
        function getHeight: Integer; virtual;
        function getImage: TImage; virtual;
  end;

implementation
uses
  NullImage, BasicColorFactory;


{AB:CODE}

procedure TPlatformBitmapBase.InitFields;
begin
  Self.alpha := 255;
  Self.basicColor := TBasicColorFactory.getInstance().NULL_COLOR;
end;
class procedure TPlatformBitmapBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PLATFORM_BITMAP_BASE := TPlatformBitmapBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlatformBitmapBase.abRead_NULL_PLATFORM_BITMAP_BASE: TPlatformBitmapBase;
begin
  abInitStatics();
  Result := abValue_NULL_PLATFORM_BITMAP_BASE;
end;


constructor TPlatformBitmapBase.Create;
begin
  inherited Create;
  InitFields;
end;
    

function TPlatformBitmapBase.getWidth: Integer;
begin
        Exit(0);
end;
    

function TPlatformBitmapBase.getHeight: Integer;
begin
        Exit(0);
end;
    

function TPlatformBitmapBase.getImage: TImage;
begin
        Exit(TNullImage.NULL_IMAGE);
end;

function abConstructTPlatformBitmapBase: TObject;
begin
  Result := TPlatformBitmapBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlatformBitmapBase, 'org.allbinary.platform.graphics.PlatformBitmapBase', @abConstructTPlatformBitmapBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlatformBitmapBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.platform.graphics.PlatformBitmapBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

