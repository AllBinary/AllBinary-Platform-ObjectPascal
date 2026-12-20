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
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGeographicMapCellHistoryProgressBase;
    class function abRead_instance: TGeographicMapCellHistoryProgressBase; static;
    class property instance: TGeographicMapCellHistoryProgressBase read abRead_instance;
        class function getInstance: TGeographicMapCellHistoryProgressBase; static;
        constructor Create;
        procedure init; virtual;
        function isAnyProgress: Boolean; virtual;
  end;

implementation

{AB:CODE}
class procedure TGeographicMapCellHistoryProgressBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGeographicMapCellHistoryProgressBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGeographicMapCellHistoryProgressBase.abRead_instance: TGeographicMapCellHistoryProgressBase;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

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

function abConstructTGeographicMapCellHistoryProgressBase: TObject;
begin
  Result := TGeographicMapCellHistoryProgressBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGeographicMapCellHistoryProgressBase, 'org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase', @abConstructTGeographicMapCellHistoryProgressBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGeographicMapCellHistoryProgressBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

