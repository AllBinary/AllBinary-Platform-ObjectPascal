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
unit ImageCompleteUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image;

type
  {AB:TYPES}
  TImageCompleteUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TImageCompleteUtil;
    class function abRead_instance: TImageCompleteUtil; static;
    class property instance: TImageCompleteUtil read abRead_instance;
    constructor Create;
        class function getInstance: TImageCompleteUtil; static;
        procedure waitForImage(image_: TImage; name: string); virtual;
  end;

implementation

{AB:CODE}
class procedure TImageCompleteUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TImageCompleteUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TImageCompleteUtil.abRead_instance: TImageCompleteUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TImageCompleteUtil.Create;
begin
  inherited Create;
end;
    

class function TImageCompleteUtil.getInstance: TImageCompleteUtil;
begin
        Exit(TImageCompleteUtil.instance);
end;
    

// throws Exception
procedure TImageCompleteUtil.waitForImage(image_: TImage; name: string);
begin
end;

function abConstructTImageCompleteUtil: TObject;
begin
  Result := TImageCompleteUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TImageCompleteUtil, 'org.allbinary.media.image.ImageCompleteUtil', @abConstructTImageCompleteUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TImageCompleteUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.image.ImageCompleteUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

