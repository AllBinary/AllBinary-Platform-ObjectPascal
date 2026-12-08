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
unit GeographicPathFinderBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CommonStrings, BasicArrayList, MultipassState;

type
  {AB:TYPES}
  TGeographicPathFinderBase = class(TObject)
  public
    commonStrings: TCommonStrings;
    class var NULL_GEOGRAPHIC_PATH_FINDER_BASE: TGeographicPathFinderBase;
    procedure InitFields;
    constructor Create;
        function searchTotalPath(startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList; totalPaths: Integer): TBasicArrayList; virtual;
        function searchTotalPathN(startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList; totalPaths: Integer; multipassState_: TMultipassState): TBasicArrayList; virtual;
  end;

implementation

{AB:CODE}

procedure TGeographicPathFinderBase.InitFields;
begin
  Self.commonStrings := TCommonStrings.getInstance();
end;

constructor TGeographicPathFinderBase.Create;
begin
  inherited Create;
  InitFields;
end;
    

// throws Exception
function TGeographicPathFinderBase.searchTotalPath(startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList; totalPaths: Integer): TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
function TGeographicPathFinderBase.searchTotalPathN(startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList; totalPaths: Integer; multipassState_: TMultipassState): TBasicArrayList;
begin
        raise SysUtils.Exception.Create('');
end;

initialization
  {AB:INITIALIZATION}
  try
  TGeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE := TGeographicPathFinderBase.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

