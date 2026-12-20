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
// package javax.microedition.lcdui
unit PreLoadPlatformImage;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PlatformImage;

type
  {AB:TYPES}
  // PlatformNullImageJavaLibrary
  TPreLoadPlatformImage = class(TPlatformImage)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPreLoadPlatformImage;
    class function abRead_instance: TPreLoadPlatformImage; static;
    class property instance: TPreLoadPlatformImage read abRead_instance;
    constructor Create;
        class function getInstance: TPreLoadPlatformImage; static;
  end;

implementation

{AB:CODE}
class procedure TPreLoadPlatformImage.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPreLoadPlatformImage.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPreLoadPlatformImage.abRead_instance: TPreLoadPlatformImage;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPreLoadPlatformImage.Create;
begin
  inherited Create;
end;
    

class function TPreLoadPlatformImage.getInstance: TPreLoadPlatformImage;
begin
        Exit(TPreLoadPlatformImage.instance);
end;

function abConstructTPreLoadPlatformImage: TObject;
begin
  Result := TPreLoadPlatformImage.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPreLoadPlatformImage, 'javax.microedition.lcdui.PreLoadPlatformImage', @abConstructTPreLoadPlatformImage);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPreLoadPlatformImage.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('javax.microedition.lcdui.PreLoadPlatformImage', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

