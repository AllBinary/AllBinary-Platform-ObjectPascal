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
unit PaintableToImageUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, PaintableInterface;

type
  {AB:TYPES}
  TPaintableToImageUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPaintableToImageUtil;
    class function abRead_instance: TPaintableToImageUtil; static;
    class property instance: TPaintableToImageUtil read abRead_instance;
    constructor Create;
        class function getImage(paintableInterface_: IPaintableInterface; width: Integer; height: Integer): TImage; static;
  end;

implementation
uses
  GameFeatureImageCacheFactory, Graphics;


{AB:CODE}
class procedure TPaintableToImageUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPaintableToImageUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPaintableToImageUtil.abRead_instance: TPaintableToImageUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPaintableToImageUtil.Create;
begin
  inherited Create;
end;
    

// throws Exception
class function TPaintableToImageUtil.getImage(paintableInterface_: IPaintableInterface; width: Integer; height: Integer): TImage;
var
  image_: TImage;
  graphics_: TGraphics;
begin
        image_ := TGameFeatureImageCacheFactory.getInstance().get(TJava.BinaryName(TJava.ToObject(TPaintableToImageUtil.instance).ClassType), width, height);
        graphics_ := image_.getGraphics();
        paintableInterface_.paint(graphics_);
        Exit(image_);
end;

function abConstructTPaintableToImageUtil: TObject;
begin
  Result := TPaintableToImageUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPaintableToImageUtil, 'org.allbinary.image.PaintableToImageUtil', @abConstructTPaintableToImageUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPaintableToImageUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.PaintableToImageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

