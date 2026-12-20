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
// package org.allbinary.game.layer.waypoint
unit CollidableWaypointBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CollidableCompositeLayer, CollidableRTSBehavior, CollidableInterfaceCompositeInterface;

type
  {AB:TYPES}
  TCollidableWaypointBehavior = class(TCollidableRTSBehavior)
  public
        constructor Create(collidable: Boolean);
        function isCollision(ownerLayer: TCollidableCompositeLayer; collisionLayer: TCollidableCompositeLayer): Boolean; override;
        procedure collide(ownerLayer: TCollidableCompositeLayer; collisionLayer: TCollidableCompositeLayer); override;
        function isCollisionInterface(ownerLayer: TCollidableCompositeLayer; collidableInterface: ICollidableInterfaceCompositeInterface): Boolean; override;
        procedure collideInterface(ownerLayer: TCollidableCompositeLayer; collidableInterface: ICollidableInterfaceCompositeInterface); override;
  end;

implementation

{AB:CODE}
    

constructor TCollidableWaypointBehavior.Create(collidable: Boolean);
begin
        inherited Create(collidable);
end;
    

function TCollidableWaypointBehavior.isCollision(ownerLayer: TCollidableCompositeLayer; collisionLayer: TCollidableCompositeLayer): Boolean;
begin
        Exit(False);
end;
    

// throws Exception
procedure TCollidableWaypointBehavior.collide(ownerLayer: TCollidableCompositeLayer; collisionLayer: TCollidableCompositeLayer);
begin
end;
    

function TCollidableWaypointBehavior.isCollisionInterface(ownerLayer: TCollidableCompositeLayer; collidableInterface: ICollidableInterfaceCompositeInterface): Boolean;
begin
        Exit(False);
end;
    

// throws Exception
procedure TCollidableWaypointBehavior.collideInterface(ownerLayer: TCollidableCompositeLayer; collidableInterface: ICollidableInterfaceCompositeInterface);
begin
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCollidableWaypointBehavior, 'org.allbinary.game.layer.waypoint.CollidableWaypointBehavior', nil);
  TJava.ClinitRan;
  {AB:END}

end.

