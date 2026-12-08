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
// package org.allbinary.game.behavior.topview
unit TopViewCharacterInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicGeographicMap, GeographicMapCellPosition, GeographicMapCellType;

type
  {AB:TYPES}
  ITopViewCharacterInterface = interface(IJavaObject) ['ITopViewCharacterInterface']
        procedure terrainMove(geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; x: Integer; y: Integer);
        procedure terrainEvent(x: Integer; y: Integer; geographicMapInterfaceArray: TArray<TBasicGeographicMap>; geographicMapCellTypeArray: TArray<TGeographicMapCellType>; geographicMapCellPosition_: TGeographicMapCellPosition);
        procedure move;
        procedure upp;
        procedure leftp;
        procedure rightp;
        procedure reset;
  end;
  TTopViewCharacterInterface = ITopViewCharacterInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

