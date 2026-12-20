{
 
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit LayerCaptionResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TLayerCaptionResources = class(TObject)
  public
    RESOURCE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLayerCaptionResources;
    class function abRead_instance: TLayerCaptionResources; static;
    class property instance: TLayerCaptionResources read abRead_instance;
    procedure InitFields;
        class function getInstance: TLayerCaptionResources; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TLayerCaptionResources.InitFields;
begin
  Self.RESOURCE := '/unit_message_bubbled_box.png';
end;
class procedure TLayerCaptionResources.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLayerCaptionResources.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLayerCaptionResources.abRead_instance: TLayerCaptionResources;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TLayerCaptionResources.getInstance: TLayerCaptionResources;
begin
        Exit(TLayerCaptionResources.instance);
end;
    

constructor TLayerCaptionResources.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTLayerCaptionResources: TObject;
begin
  Result := TLayerCaptionResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLayerCaptionResources, 'org.allbinary.game.layer.LayerCaptionResources', @abConstructTLayerCaptionResources);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLayerCaptionResources.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.LayerCaptionResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

