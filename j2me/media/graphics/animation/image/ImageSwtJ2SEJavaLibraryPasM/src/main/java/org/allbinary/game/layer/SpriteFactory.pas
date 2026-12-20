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
// package org.allbinary.game.layer
unit SpriteFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, Sprite, LogUtil, SpriteFactoryInterface;

type
  {AB:TYPES}
  TSpriteFactory = class(TInterfacedObject, ISpriteFactoryInterface)
  public
    logUtil: TLogUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSpriteFactory;
    class function abRead_instance: TSpriteFactory; static;
    class property instance: TSpriteFactory read abRead_instance;
    procedure InitFields;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TSpriteFactory; static;
        function createSprite(image_: TImage; frameWidth: Integer; frameHeight: Integer): TSprite; virtual;
  end;

implementation
uses
  CommonSeps, CommonStrings, StringMaker;


{AB:CODE}

procedure TSpriteFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;
class procedure TSpriteFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSpriteFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSpriteFactory.abRead_instance: TSpriteFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TSpriteFactory.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TSpriteFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TSpriteFactory.getInstance: TSpriteFactory;
begin
        Exit(TSpriteFactory.instance);
end;
    

function TSpriteFactory.createSprite(image_: TImage; frameWidth: Integer; frameHeight: Integer): TSprite;
begin
        Exit(TSprite.Create(image_, frameWidth, frameHeight));
end;

function abConstructTSpriteFactory: TObject;
begin
  Result := TSpriteFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSpriteFactory, 'org.allbinary.game.layer.SpriteFactory', @abConstructTSpriteFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSpriteFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.SpriteFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

