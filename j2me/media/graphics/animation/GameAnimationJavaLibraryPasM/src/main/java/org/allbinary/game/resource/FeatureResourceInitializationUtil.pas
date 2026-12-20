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
// package org.allbinary.game.resource
unit FeatureResourceInitializationUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil;

type
  {AB:TYPES}
  TFeatureResourceInitializationUtil = class(TObject)
  public
    logUtil: TLogUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TFeatureResourceInitializationUtil;
    class function abRead_instance: TFeatureResourceInitializationUtil; static;
    class property instance: TFeatureResourceInitializationUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TFeatureResourceInitializationUtil; static;
        procedure init(level: Integer); virtual;
  end;

implementation
uses
  FeaturedResourceFactory, FeaturedResourceRelativeRelationshipFactory, FeaturedAnimationInterfaceFactoryInterfaceFactory, CommonStrings;


{AB:CODE}

procedure TFeatureResourceInitializationUtil.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;
class procedure TFeatureResourceInitializationUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TFeatureResourceInitializationUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TFeatureResourceInitializationUtil.abRead_instance: TFeatureResourceInitializationUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TFeatureResourceInitializationUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TFeatureResourceInitializationUtil.getInstance: TFeatureResourceInitializationUtil;
begin
        Exit(TFeatureResourceInitializationUtil.instance);
end;
    

// throws Exception
procedure TFeatureResourceInitializationUtil.init(level: Integer);
var
  commonStrings_: TCommonStrings;
  featuredResourceFactory_: TFeaturedResourceFactory;
begin
        commonStrings_ := TCommonStrings.getInstance();
        Self.logUtil.putF(commonStrings_.START, TJava.Box(Self), commonStrings_.INIT);
        featuredResourceFactory_ := TFeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
        featuredResourceFactory_.init(level);
        TFeaturedResourceRelativeRelationshipFactory.getInstance().init(level);
end;

function abConstructTFeatureResourceInitializationUtil: TObject;
begin
  Result := TFeatureResourceInitializationUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFeatureResourceInitializationUtil, 'org.allbinary.game.resource.FeatureResourceInitializationUtil', @abConstructTFeatureResourceInitializationUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TFeatureResourceInitializationUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.resource.FeatureResourceInitializationUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

