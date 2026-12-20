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
// package org.allbinary.media.image
unit ImageRotationUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image;

type
  {AB:TYPES}
  TImageRotationUtil = class(TObject)
  public
    anchor: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TImageRotationUtil;
    class function abRead_instance: TImageRotationUtil; static;
    class property instance: TImageRotationUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TImageRotationUtil; static;
        constructor Create;
        function createRotatedImage(originalImage: TImage; rotationInDegrees: Integer): TImage; virtual;
  end;

implementation
uses
  Anchor;


{AB:CODE}

procedure TImageRotationUtil.InitFields;
begin
  Self.anchor := TAnchor.TOP_LEFT;
end;
class procedure TImageRotationUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TImageRotationUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TImageRotationUtil.abRead_instance: TImageRotationUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TImageRotationUtil.getInstance: TImageRotationUtil;
begin
        Exit(TImageRotationUtil.instance);
end;
    

constructor TImageRotationUtil.Create;
begin
    inherited Create;
    InitFields;
end;
    

// throws Exception
function TImageRotationUtil.createRotatedImage(originalImage: TImage; rotationInDegrees: Integer): TImage;
begin
        Exit(originalImage);
end;

function abConstructTImageRotationUtil: TObject;
begin
  Result := TImageRotationUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageRotationUtil, 'org.allbinary.media.image.ImageRotationUtil', @abConstructTImageRotationUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TImageRotationUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.image.ImageRotationUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

