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
// package org.allbinary.platform.opengles
unit PlatformTextureBaseFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, Image, CommonStrings;

type
  {AB:TYPES}
  TPlatformTextureBaseFactory = class(TObject)
  public
    commonStrings: TCommonStrings;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_PLATFORM_TEXTURE_BASE_FACTORY: TPlatformTextureBaseFactory;
    class function abRead_NULL_PLATFORM_TEXTURE_BASE_FACTORY: TPlatformTextureBaseFactory; static;
    class property NULL_PLATFORM_TEXTURE_BASE_FACTORY: TPlatformTextureBaseFactory read abRead_NULL_PLATFORM_TEXTURE_BASE_FACTORY;
    procedure InitFields;
    constructor Create;
        procedure load(gl: IGL10; target: Integer; level: Integer; image_: TImage; border: Integer; flip: Boolean); virtual;
  end;

implementation

{AB:CODE}

procedure TPlatformTextureBaseFactory.InitFields;
begin
  Self.commonStrings := TCommonStrings.getInstance();
end;
class procedure TPlatformTextureBaseFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_PLATFORM_TEXTURE_BASE_FACTORY := TPlatformTextureBaseFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPlatformTextureBaseFactory.abRead_NULL_PLATFORM_TEXTURE_BASE_FACTORY: TPlatformTextureBaseFactory;
begin
  abInitStatics();
  Result := abValue_NULL_PLATFORM_TEXTURE_BASE_FACTORY;
end;


constructor TPlatformTextureBaseFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

procedure TPlatformTextureBaseFactory.load(gl: IGL10; target: Integer; level: Integer; image_: TImage; border: Integer; flip: Boolean);
begin
end;

function abConstructTPlatformTextureBaseFactory: TObject;
begin
  Result := TPlatformTextureBaseFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPlatformTextureBaseFactory, 'org.allbinary.platform.opengles.PlatformTextureBaseFactory', @abConstructTPlatformTextureBaseFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPlatformTextureBaseFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.platform.opengles.PlatformTextureBaseFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

