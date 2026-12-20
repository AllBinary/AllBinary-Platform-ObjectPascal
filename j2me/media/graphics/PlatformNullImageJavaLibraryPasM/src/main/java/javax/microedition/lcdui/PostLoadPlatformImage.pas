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
unit PostLoadPlatformImage;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, PlatformImage;

type
  {AB:TYPES}
  // PlatformNullImageJavaLibrary
  TPostLoadPlatformImage = class(TPlatformImage)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPostLoadPlatformImage;
    class function abRead_instance: TPostLoadPlatformImage; static;
    class property instance: TPostLoadPlatformImage read abRead_instance;
    constructor Create;
        class function getInstance: TPostLoadPlatformImage; static;
  end;

implementation

{AB:CODE}
class procedure TPostLoadPlatformImage.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPostLoadPlatformImage.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPostLoadPlatformImage.abRead_instance: TPostLoadPlatformImage;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPostLoadPlatformImage.Create;
begin
  inherited Create;
end;
    

class function TPostLoadPlatformImage.getInstance: TPostLoadPlatformImage;
begin
        Exit(TPostLoadPlatformImage.instance);
end;

function abConstructTPostLoadPlatformImage: TObject;
begin
  Result := TPostLoadPlatformImage.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPostLoadPlatformImage, 'javax.microedition.lcdui.PostLoadPlatformImage', @abConstructTPostLoadPlatformImage);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPostLoadPlatformImage.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('javax.microedition.lcdui.PostLoadPlatformImage', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

