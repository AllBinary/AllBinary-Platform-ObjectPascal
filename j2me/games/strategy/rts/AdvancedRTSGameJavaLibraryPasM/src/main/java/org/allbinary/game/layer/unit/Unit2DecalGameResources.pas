{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
unit Unit2DecalGameResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicGameResources;

type
  {AB:TYPES}
  TUnit2DecalGameResources = class(TBasicGameResources)
  public
    class var instance: TObject;
        class function getInstance: TBasicGameResources; static;
        constructor Create;
        procedure append(ROOT: string; sizeString: string); override;
        function getString: string; override;
  end;

implementation
uses
  GameGraphicsResourceUtil, AndroidUtil, GraphicsFeatureFactory, NullUtil;


{AB:CODE}
    

class function TUnit2DecalGameResources.getInstance: TBasicGameResources;
begin
        if (TUnit2DecalGameResources.instance) = (TNullUtil.getInstance().NULL_OBJECT) then begin
            TUnit2DecalGameResources.instance := TUnit2DecalGameResources.Create();
        end;
        Exit(TUnit2DecalGameResources(TJava.ToObject(TUnit2DecalGameResources.instance)));
end;
    

constructor TUnit2DecalGameResources.Create;
var
  ROOT: string;
  SMALL: string;
  MEDIUM: string;
  SIZE_FOUR: string;
  SIZE_FIVE: string;
  SIZE_SIX: string;
  SIZE: TArray<string>;
begin
    inherited Create;
        ROOT := '/unit_decal';
        SMALL := '_30_by_30.png';
        MEDIUM := SMALL;
        SIZE_FOUR := SMALL;
        SIZE_FIVE := SMALL;
        SIZE_SIX := SMALL;
        SIZE := TArray<string>.Create(SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX);
        inherited init(ROOT, SIZE);
end;
    

// throws Exception
procedure TUnit2DecalGameResources.append(ROOT: string; sizeString: string);
begin
        inherited append(ROOT, sizeString);
end;
    

// throws Exception
function TUnit2DecalGameResources.getString: string;
begin
        if TAndroidUtil.isAndroid() then begin
            Exit(TGameGraphicsResourceUtil.getInstance().getStringForFeature(TGraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS));
        end else begin
            Exit(inherited getString());
        end;
end;

function abConstructTUnit2DecalGameResources: TObject;
begin
  Result := TUnit2DecalGameResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TUnit2DecalGameResources, 'org.allbinary.game.layer.unit.Unit2DecalGameResources', @abConstructTUnit2DecalGameResources);
  try
  TUnit2DecalGameResources.instance := TJava.Box(TNullUtil.getInstance().NULL_OBJECT);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.unit.Unit2DecalGameResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

