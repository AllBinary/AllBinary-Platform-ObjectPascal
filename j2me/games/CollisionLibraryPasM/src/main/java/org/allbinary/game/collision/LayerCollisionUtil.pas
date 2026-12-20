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
// package org.allbinary.game.collision
unit LayerCollisionUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayer, CollisionProcessor;

type
  {AB:TYPES}
  TLayerCollisionUtil = class(TObject)
  public
    collisionProcessor: TCollisionProcessor;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLayerCollisionUtil;
    class function abRead_instance: TLayerCollisionUtil; static;
    class property instance: TLayerCollisionUtil read abRead_instance;
    procedure InitFields;
        class function getInstance: TLayerCollisionUtil; static;
        constructor Create;
        function isCollision(myLayer: TAllBinaryLayer; myLayer2: TAllBinaryLayer): Boolean; virtual;
  end;

implementation
uses
  Collision2DProcessor, CollisionThreedProcessor, Features, GameFeatureFactory, OpenGLFeatureUtil;


{AB:CODE}

procedure TLayerCollisionUtil.InitFields;
begin
  
end;
class procedure TLayerCollisionUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLayerCollisionUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLayerCollisionUtil.abRead_instance: TLayerCollisionUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TLayerCollisionUtil.getInstance: TLayerCollisionUtil;
begin
        Exit(TLayerCollisionUtil.instance);
end;
    

constructor TLayerCollisionUtil.Create;
var
  features_: TFeatures;
  gameFeatureFactory_: TGameFeatureFactory;
begin
    inherited Create;
    InitFields;
        features_ := TFeatures.getInstance();
        gameFeatureFactory_ := TGameFeatureFactory.getInstance();
        if (TOpenGLFeatureUtil.getInstance().isAnyThreed()) and (not (features_.isFeature(gameFeatureFactory_.COLLISIONS_FORCED_TWO_DIMENSIONAL))) then begin
            Self.collisionProcessor := TCollisionThreedProcessor.Create();
        end else begin
            Self.collisionProcessor := TCollision2DProcessor.Create();
        end;
end;
    

function TLayerCollisionUtil.isCollision(myLayer: TAllBinaryLayer; myLayer2: TAllBinaryLayer): Boolean;
begin
        Exit(Self.collisionProcessor.isCollision(myLayer, myLayer2));
end;

function abConstructTLayerCollisionUtil: TObject;
begin
  Result := TLayerCollisionUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLayerCollisionUtil, 'org.allbinary.game.collision.LayerCollisionUtil', @abConstructTLayerCollisionUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLayerCollisionUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.collision.LayerCollisionUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

