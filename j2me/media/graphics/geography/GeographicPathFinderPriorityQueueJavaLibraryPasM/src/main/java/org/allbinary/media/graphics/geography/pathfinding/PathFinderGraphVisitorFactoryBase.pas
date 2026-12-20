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
// package org.allbinary.media.graphics.geography.pathfinding
unit PathFinderGraphVisitorFactoryBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicGeographicMap, PathFinderGraphVisitorBase;

type
  {AB:TYPES}
  TPathFinderGraphVisitorFactoryBase = class(TObject)
  public
    constructor Create;
        function getInstance(geographicMapInterface: TBasicGeographicMap): TPathFinderGraphVisitorBase; virtual;
  end;

implementation

{AB:CODE}

constructor TPathFinderGraphVisitorFactoryBase.Create;
begin
  inherited Create;
end;
    

function TPathFinderGraphVisitorFactoryBase.getInstance(geographicMapInterface: TBasicGeographicMap): TPathFinderGraphVisitorBase;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTPathFinderGraphVisitorFactoryBase: TObject;
begin
  Result := TPathFinderGraphVisitorFactoryBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPathFinderGraphVisitorFactoryBase, 'org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase', @abConstructTPathFinderGraphVisitorFactoryBase);
  TJava.ClinitRan;
  {AB:END}

end.

