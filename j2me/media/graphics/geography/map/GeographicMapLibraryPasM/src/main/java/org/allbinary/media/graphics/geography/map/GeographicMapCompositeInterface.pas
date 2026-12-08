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
// package org.allbinary.media.graphics.geography.map
unit GeographicMapCompositeInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GeographicMapCellType, BasicGeographicMap;

type
  {AB:TYPES}
  IGeographicMapCompositeInterface = interface(IJavaObject) ['IGeographicMapCompositeInterface']
        function geographicMapCellTypeArray: TArray<TGeographicMapCellType>;
        function getGeographicMapInterface: TArray<TBasicGeographicMap>;
        procedure setGeographicMapInterface(geographicMapInterface: TArray<TBasicGeographicMap>);
  end;
  TGeographicMapCompositeInterface = IGeographicMapCompositeInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

