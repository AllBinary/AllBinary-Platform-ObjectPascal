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
unit PathFinderGraphVisitorBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList;

type
  {AB:TYPES}
  // 1.4.2
  TPathFinderGraphVisitorBase = class(TObject)
  public
    constructor Create;
        procedure visit(graph: TObject; startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList); virtual;
        procedure fixPath(startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList; pathList: TBasicArrayList); virtual;
        function isValid(graphPath: TObject): Boolean; virtual;
        function getInvalidReason(graphPath: TObject): string; virtual;
  end;

implementation

{AB:CODE}

constructor TPathFinderGraphVisitorBase.Create;
begin
  inherited Create;
end;
    

// throws Exception
procedure TPathFinderGraphVisitorBase.visit(graph: TObject; startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList);
begin
        raise SysUtils.Exception.Create('');
end;
    

// throws Exception
procedure TPathFinderGraphVisitorBase.fixPath(startPathFindingNodeList: TBasicArrayList; endPathFindingNodeList: TBasicArrayList; pathList: TBasicArrayList);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TPathFinderGraphVisitorBase.isValid(graphPath: TObject): Boolean;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TPathFinderGraphVisitorBase.getInvalidReason(graphPath: TObject): string;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTPathFinderGraphVisitorBase: TObject;
begin
  Result := TPathFinderGraphVisitorBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPathFinderGraphVisitorBase, 'org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase', @abConstructTPathFinderGraphVisitorBase);
  TJava.ClinitRan;
  {AB:END}

end.

