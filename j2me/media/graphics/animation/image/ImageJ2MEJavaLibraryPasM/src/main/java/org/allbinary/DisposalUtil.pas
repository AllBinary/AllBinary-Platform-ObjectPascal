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
// package org.allbinary
unit DisposalUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, Resource;

type
  {AB:TYPES}
  TDisposalUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDisposalUtil;
    class function abRead_instance: TDisposalUtil; static;
    class property instance: TDisposalUtil read abRead_instance;
    constructor Create;
        class function getInstance: TDisposalUtil; static;
        procedure disposeImage(image_: TImage); virtual;
        procedure disposeResource(resource_: TResource); virtual;
  end;

implementation

{AB:CODE}
class procedure TDisposalUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDisposalUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDisposalUtil.abRead_instance: TDisposalUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TDisposalUtil.Create;
begin
  inherited Create;
end;
    

class function TDisposalUtil.getInstance: TDisposalUtil;
begin
        Exit(TDisposalUtil.instance);
end;
    

procedure TDisposalUtil.disposeImage(image_: TImage);
begin
end;
    

procedure TDisposalUtil.disposeResource(resource_: TResource);
begin
        if not (resource_.isDisposed()) then begin
            resource_.dispose_();
        end;
end;

function abConstructTDisposalUtil: TObject;
begin
  Result := TDisposalUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDisposalUtil, 'org.allbinary.DisposalUtil', @abConstructTDisposalUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDisposalUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.DisposalUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

