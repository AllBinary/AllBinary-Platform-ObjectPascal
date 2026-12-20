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
// package org.allbinary.view
unit ViewPositionBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GPoint;

type
  {AB:TYPES}
  TViewPositionBase = class(TGPoint)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_VIEW_POSITION: TViewPositionBase;
    class function abRead_NULL_VIEW_POSITION: TViewPositionBase; static;
    class property NULL_VIEW_POSITION: TViewPositionBase read abRead_NULL_VIEW_POSITION;
        constructor Create(x: Integer; y: Integer; z: Integer);
        function getX2: Integer; virtual;
        function getY2: Integer; virtual;
        function getZ2: Integer; virtual;
        procedure setAllbinaryLayer(allbinaryLayer: TObject); virtual;
  end;

implementation

{AB:CODE}
class procedure TViewPositionBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_VIEW_POSITION := TViewPositionBase.Create(0, 0, 0);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TViewPositionBase.abRead_NULL_VIEW_POSITION: TViewPositionBase;
begin
  abInitStatics();
  Result := abValue_NULL_VIEW_POSITION;
end;

    

constructor TViewPositionBase.Create(x: Integer; y: Integer; z: Integer);
begin
        inherited Create(x, y, z);
end;
    

function TViewPositionBase.getX2: Integer;
begin
        Exit(Self.getX());
end;
    

function TViewPositionBase.getY2: Integer;
begin
        Exit(Self.getY());
end;
    

function TViewPositionBase.getZ2: Integer;
begin
        Exit(Self.getZ());
end;
    

procedure TViewPositionBase.setAllbinaryLayer(allbinaryLayer: TObject);
begin
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TViewPositionBase, 'org.allbinary.view.ViewPositionBase', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TViewPositionBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.view.ViewPositionBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

