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
unit PreResourceImageUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL, Graphics, Image;

type
  {AB:TYPES}
  TPreResourceImageUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPreResourceImageUtil;
    class function abRead_instance: TPreResourceImageUtil; static;
    class property instance: TPreResourceImageUtil read abRead_instance;
    constructor Create;
        class function getInstance: TPreResourceImageUtil; static;
        function encapsulate(image_: TImage): TImage; virtual;
        procedure updateGL(gl_: IGL; image_: TImage); virtual;
        procedure update(graphics_: TGraphics; image_: TImage); virtual;
  end;

implementation

{AB:CODE}
class procedure TPreResourceImageUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPreResourceImageUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPreResourceImageUtil.abRead_instance: TPreResourceImageUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPreResourceImageUtil.Create;
begin
  inherited Create;
end;
    

class function TPreResourceImageUtil.getInstance: TPreResourceImageUtil;
begin
        Exit(TPreResourceImageUtil.instance);
end;
    

function TPreResourceImageUtil.encapsulate(image_: TImage): TImage;
begin
        Exit(image_);
end;
    

procedure TPreResourceImageUtil.updateGL(gl_: IGL; image_: TImage);
begin
end;
    

procedure TPreResourceImageUtil.update(graphics_: TGraphics; image_: TImage);
begin
end;

function abConstructTPreResourceImageUtil: TObject;
begin
  Result := TPreResourceImageUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPreResourceImageUtil, 'org.allbinary.image.PreResourceImageUtil', @abConstructTPreResourceImageUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPreResourceImageUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.PreResourceImageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

