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
unit Special3GameInputInterfaceProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameKeyEvent, AllBinaryLayerManager, SpecialGameInputInterface, SpecialGameInputInterfaceProcessor;

type
  {AB:TYPES}
  TSpecial3GameInputInterfaceProcessor = class(TSpecialGameInputInterfaceProcessor)
  public
        constructor Create(collidableDestroyableDamageableLayer: ISpecialGameInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;

implementation

{AB:CODE}
    

constructor TSpecial3GameInputInterfaceProcessor.Create(collidableDestroyableDamageableLayer: ISpecialGameInputInterface);
begin
        inherited Create(collidableDestroyableDamageableLayer);
end;
    

// throws Exception
procedure TSpecial3GameInputInterfaceProcessor.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
        Self.specialGameInputInterface.special3(allbinaryLayerManager_, gameKeyEvent_);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSpecial3GameInputInterfaceProcessor, 'org.allbinary.game.layer.special.Special3GameInputInterfaceProcessor', nil);
  TJava.ClinitRan;
  {AB:END}

end.

