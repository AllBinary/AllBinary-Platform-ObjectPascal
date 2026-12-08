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
// package org.allbinary.media.graphics.geography.map.drop
unit DropCellPositionGeneratorInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryGameLayerManager, AllBinaryLayerManager, BasicGeographicMap, GeographicMapCellPosition;

type
  {AB:TYPES}
  IDropCellPositionGeneratorInterface = interface(IJavaObject) ['IDropCellPositionGeneratorInterface']
        function getName: string;
        procedure update(allBinaryGameLayerManager_: TAllBinaryGameLayerManager; geographicMapInterface: TBasicGeographicMap);
        procedure processTick(allBinaryLayerManager_: TAllBinaryLayerManager);
        function isDropAllowedAt(geographicMapCellPosition_: TGeographicMapCellPosition): Boolean;
  end;
  TDropCellPositionGeneratorInterface = IDropCellPositionGeneratorInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

