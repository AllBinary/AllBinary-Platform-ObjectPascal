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
// package org.allbinary.game.layer.special
unit SpecialStrafeRightGameInputInterfaceProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyEvent, AllBinaryLayerManager, SpecialGameInputInterface, SpecialGameInputInterfaceProcessor;

type
  {AB:TYPES}
  TSpecialStrafeRightGameInputInterfaceProcessor = class(TSpecialGameInputInterfaceProcessor)
  public
        constructor Create(collidableDestroyableDamageableLayer: ISpecialGameInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;

implementation

{AB:CODE}
    

constructor TSpecialStrafeRightGameInputInterfaceProcessor.Create(collidableDestroyableDamageableLayer: ISpecialGameInputInterface);
begin
        inherited Create(collidableDestroyableDamageableLayer);
end;
    

// throws Exception
procedure TSpecialStrafeRightGameInputInterfaceProcessor.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
        Self.specialGameInputInterface.strafeRight();
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSpecialStrafeRightGameInputInterfaceProcessor, 'org.allbinary.game.layer.special.SpecialStrafeRightGameInputInterfaceProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

