{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
unit GeographicMapCellHistoryProgressBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGeographicMapCellHistoryProgressBase = class(TObject)
  public
    class var instance: TGeographicMapCellHistoryProgressBase;
        class function getInstance: TGeographicMapCellHistoryProgressBase; static;
        constructor Create;
        procedure init; virtual;
        function isAnyProgress: Boolean; virtual;
  end;

implementation

{AB:CODE}
    

class function TGeographicMapCellHistoryProgressBase.getInstance: TGeographicMapCellHistoryProgressBase;
begin
        Exit(TGeographicMapCellHistoryProgressBase.instance);
end;
    

constructor TGeographicMapCellHistoryProgressBase.Create;
begin
    inherited Create;
end;
    

procedure TGeographicMapCellHistoryProgressBase.init;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TGeographicMapCellHistoryProgressBase.isAnyProgress: Boolean;
begin
        raise SysUtils.Exception.Create('');
end;

initialization
  {AB:INITIALIZATION}
  try
  TGeographicMapCellHistoryProgressBase.instance := TGeographicMapCellHistoryProgressBase.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

