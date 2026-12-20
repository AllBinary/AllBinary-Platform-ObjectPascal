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
// package org.allbinary.game.ag.ai
unit NullAI;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ArtificialIntelligence, AllBinaryLayerManager;

type
  {AB:TYPES}
  TNullAI = class(TArtificialIntelligence)
  public
        constructor Create;
        procedure processAI(allBinaryLayerManager_: TAllBinaryLayerManager); override;
  end;

implementation

{AB:CODE}
    

constructor TNullAI.Create;
begin
    inherited Create;
end;
    

// throws Exception
procedure TNullAI.processAI(allBinaryLayerManager_: TAllBinaryLayerManager);
begin
end;

function abConstructTNullAI: TObject;
begin
  Result := TNullAI.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullAI, 'org.allbinary.game.ag.ai.NullAI', @abConstructTNullAI);
  TJava.ClinitRan;
  {AB:END}

end.

