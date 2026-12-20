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
// package org.allbinary.game.input
unit GameInputLayerManager;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABLayerManager;

type
  {AB:TYPES}
  TGameInputLayerManager = class(TABLayerManager)
  public
        constructor Create;
  end;

implementation
uses
  LayerManagerNoDebug;


{AB:CODE}
    

constructor TGameInputLayerManager.Create;
begin
        inherited Create(TLayerManagerNoDebug.getInstance());
end;

function abConstructTGameInputLayerManager: TObject;
begin
  Result := TGameInputLayerManager.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameInputLayerManager, 'org.allbinary.game.input.GameInputLayerManager', @abConstructTGameInputLayerManager);
  TJava.ClinitRan;
  {AB:END}

end.

