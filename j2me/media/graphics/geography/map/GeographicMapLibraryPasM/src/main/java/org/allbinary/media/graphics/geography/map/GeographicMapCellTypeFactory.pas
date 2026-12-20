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
unit GeographicMapCellTypeFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, GeographicMapCellType;

type
  {AB:TYPES}
  TGeographicMapCellTypeFactory = class(TObject)
  public
    logUtil: TLogUtil;
    geographicMapCellTypeArray: TArray<TGeographicMapCellType>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGeographicMapCellTypeFactory;
    class function abRead_instance: TGeographicMapCellTypeFactory; static;
    class property instance: TGeographicMapCellTypeFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGeographicMapCellTypeFactory; static;
        function get(type_: Integer): TGeographicMapCellType; virtual;
        function getGeographicMapCellTypeArray: TArray<TGeographicMapCellType>; virtual;
        function getStartType: Integer; virtual;
        function getEndType: Integer; virtual;
        function getEmptyType: Integer; virtual;
        function isPath(cellType: TGeographicMapCellType): Boolean; virtual;
  end;

implementation

{AB:CODE}

procedure TGeographicMapCellTypeFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
  Self.geographicMapCellTypeArray := TJava.NewArray<TGeographicMapCellType>(512);
end;
class procedure TGeographicMapCellTypeFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGeographicMapCellTypeFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGeographicMapCellTypeFactory.abRead_instance: TGeographicMapCellTypeFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGeographicMapCellTypeFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGeographicMapCellTypeFactory.getInstance: TGeographicMapCellTypeFactory;
begin
        Exit(TGeographicMapCellTypeFactory.instance);
end;
    

function TGeographicMapCellTypeFactory.get(type_: Integer): TGeographicMapCellType;
begin
        Exit(Self.geographicMapCellTypeArray[type_]);
end;
    

function TGeographicMapCellTypeFactory.getGeographicMapCellTypeArray: TArray<TGeographicMapCellType>;
begin
        Exit(Self.geographicMapCellTypeArray);
end;
    

function TGeographicMapCellTypeFactory.getStartType: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TGeographicMapCellTypeFactory.getEndType: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TGeographicMapCellTypeFactory.getEmptyType: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TGeographicMapCellTypeFactory.isPath(cellType: TGeographicMapCellType): Boolean;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTGeographicMapCellTypeFactory: TObject;
begin
  Result := TGeographicMapCellTypeFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGeographicMapCellTypeFactory, 'org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory', @abConstructTGeographicMapCellTypeFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGeographicMapCellTypeFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

