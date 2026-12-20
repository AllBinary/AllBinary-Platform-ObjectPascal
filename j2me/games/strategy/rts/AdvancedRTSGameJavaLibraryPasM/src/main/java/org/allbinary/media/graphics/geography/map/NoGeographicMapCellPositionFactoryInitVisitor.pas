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
// package org.allbinary.media.graphics.geography.map
unit NoGeographicMapCellPositionFactoryInitVisitor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryTiledLayer, GeographicMapCellPosition, GeographicMapCellPositionFactoryInitVisitorInterface;

type
  {AB:TYPES}
  TNoGeographicMapCellPositionFactoryInitVisitor = class(TInterfacedObject, IGeographicMapCellPositionFactoryInitVisitorInterface)
  public
    function JavaObject: TObject;
    constructor Create;
        procedure visit(tiledLayer: TAllBinaryTiledLayer; cellPosition: TGeographicMapCellPosition); virtual;
  end;

implementation

{AB:CODE}

function TNoGeographicMapCellPositionFactoryInitVisitor.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNoGeographicMapCellPositionFactoryInitVisitor.Create;
begin
  inherited Create;
end;
    

// throws Exception
procedure TNoGeographicMapCellPositionFactoryInitVisitor.visit(tiledLayer: TAllBinaryTiledLayer; cellPosition: TGeographicMapCellPosition);
begin
end;

function abConstructTNoGeographicMapCellPositionFactoryInitVisitor: TObject;
begin
  Result := TNoGeographicMapCellPositionFactoryInitVisitor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoGeographicMapCellPositionFactoryInitVisitor, 'org.allbinary.media.graphics.geography.map.NoGeographicMapCellPositionFactoryInitVisitor', @abConstructTNoGeographicMapCellPositionFactoryInitVisitor);
  TJava.ClinitRan;
  {AB:END}

end.

