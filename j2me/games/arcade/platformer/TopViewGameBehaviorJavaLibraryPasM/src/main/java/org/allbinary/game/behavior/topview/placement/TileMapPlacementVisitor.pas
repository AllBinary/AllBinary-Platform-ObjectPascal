{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview.placement
unit TileMapPlacementVisitor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TiledMap;

type
  {AB:TYPES}
  TTileMapPlacementVisitor = class(TObject)
  public
    constructor Create;
        procedure visit(lastMap: TTiledMap; mapData: TArray<TArray<Integer>>); virtual;
  end;

implementation

{AB:CODE}

constructor TTileMapPlacementVisitor.Create;
begin
  inherited Create;
end;
    

procedure TTileMapPlacementVisitor.visit(lastMap: TTiledMap; mapData: TArray<TArray<Integer>>);
begin
end;

function abConstructTTileMapPlacementVisitor: TObject;
begin
  Result := TTileMapPlacementVisitor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTileMapPlacementVisitor, 'org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor', @abConstructTTileMapPlacementVisitor);
  TJava.ClinitRan;
  {AB:END}

end.

