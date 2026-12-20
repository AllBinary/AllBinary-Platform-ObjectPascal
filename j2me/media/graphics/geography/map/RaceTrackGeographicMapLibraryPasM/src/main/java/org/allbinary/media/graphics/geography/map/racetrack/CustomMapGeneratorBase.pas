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
// package org.allbinary.media.graphics.geography.map.racetrack
unit CustomMapGeneratorBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TCustomMapGeneratorBase = class(TObject)
  public
    constructor Create;
        procedure copyMapIntoCustomMap; virtual;
        function getCustomMapArray: TArray<TArray<Integer>>; virtual;
        function getCustomType(column: Integer; row: Integer; currentType: Integer): Integer; virtual;
  end;

implementation
uses
  NullUtil;


{AB:CODE}

constructor TCustomMapGeneratorBase.Create;
begin
  inherited Create;
end;
    

// throws Exception
procedure TCustomMapGeneratorBase.copyMapIntoCustomMap;
begin
end;
    

function TCustomMapGeneratorBase.getCustomMapArray: TArray<TArray<Integer>>;
begin
        Exit(TNullUtil.getInstance().NULL_INT_ARRAY_ARRAY);
end;
    

// throws Exception
function TCustomMapGeneratorBase.getCustomType(column: Integer; row: Integer; currentType: Integer): Integer;
begin
        Exit(-1);
end;

function abConstructTCustomMapGeneratorBase: TObject;
begin
  Result := TCustomMapGeneratorBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCustomMapGeneratorBase, 'org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase', @abConstructTCustomMapGeneratorBase);
  TJava.ClinitRan;
  {AB:END}

end.

