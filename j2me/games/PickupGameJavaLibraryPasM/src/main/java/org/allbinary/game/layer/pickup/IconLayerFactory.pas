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
// package org.allbinary.game.layer.pickup
unit IconLayerFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Animation, IconLayer;

type
  {AB:TYPES}
  TIconLayerFactory = class(TObject)
  public
    constructor Create;
        class function getInstance(animationInterface: TAnimation; width: Integer; height: Integer): TIconLayer; static;
  end;

implementation

{AB:CODE}

constructor TIconLayerFactory.Create;
begin
  inherited Create;
end;
    

// throws Exception
class function TIconLayerFactory.getInstance(animationInterface: TAnimation; width: Integer; height: Integer): TIconLayer;
begin
        Exit(TIconLayer.Create(animationInterface, width, height));
end;

function abConstructTIconLayerFactory: TObject;
begin
  Result := TIconLayerFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TIconLayerFactory, 'org.allbinary.game.layer.pickup.IconLayerFactory', @abConstructTIconLayerFactory);
  TJava.ClinitRan;
  {AB:END}

end.

