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
unit PathData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPathData = class(TObject)
  public
    OFFSET: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPathData;
    class function abRead_instance: TPathData; static;
    class property instance: TPathData read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TPathData; static;
  end;

implementation

{AB:CODE}

procedure TPathData.InitFields;
begin
  Self.OFFSET := 400;
end;
class procedure TPathData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPathData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPathData.abRead_instance: TPathData;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPathData.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TPathData.getInstance: TPathData;
begin
        Exit(TPathData.instance);
end;

function abConstructTPathData: TObject;
begin
  Result := TPathData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPathData, 'org.allbinary.media.graphics.geography.map.PathData', @abConstructTPathData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPathData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.PathData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

