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
// package org.allbinary.game.tick
unit TickableLayerManager;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABLayerManager;

type
  {AB:TYPES}
  TTickableLayerManager = class(TABLayerManager)
  public
        constructor Create;
  end;

implementation
uses
  LayerManagerNoDebug;


{AB:CODE}
    

constructor TTickableLayerManager.Create;
begin
        inherited Create(TLayerManagerNoDebug.getInstance());
end;

function abConstructTTickableLayerManager: TObject;
begin
  Result := TTickableLayerManager.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTickableLayerManager, 'org.allbinary.game.tick.TickableLayerManager', @abConstructTTickableLayerManager);
  TJava.ClinitRan;
  {AB:END}

end.

