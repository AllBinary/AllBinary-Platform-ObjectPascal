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
// package org.allbinary.graphics.displayable
unit GameTickDisplayInfoSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DisplayInfoSingleton;

type
  {AB:TYPES}
  TGameTickDisplayInfoSingleton = class(TObject)
  public
    displayInfoSingleton: TDisplayInfoSingleton;
    lastWidth: Integer;
    lastHeight: Integer;
    lastHalfWidth: Integer;
    lastHalfHeight: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameTickDisplayInfoSingleton;
    class function abRead_instance: TGameTickDisplayInfoSingleton; static;
    class property instance: TGameTickDisplayInfoSingleton read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameTickDisplayInfoSingleton; static;
        procedure update; virtual;
        function getLastWidth: Integer; virtual;
        function getLastHeight: Integer; virtual;
        function getLastHalfWidth: Integer; virtual;
        function getLastHalfHeight: Integer; virtual;
  end;

implementation

{AB:CODE}

procedure TGameTickDisplayInfoSingleton.InitFields;
begin
  Self.displayInfoSingleton := TDisplayInfoSingleton.getInstance();
  Self.lastWidth := Self.displayInfoSingleton.getLastWidth();
  Self.lastHeight := Self.displayInfoSingleton.getLastHeight();
  Self.lastHalfWidth := Self.displayInfoSingleton.getLastHalfWidth();
  Self.lastHalfHeight := Self.displayInfoSingleton.getLastHalfHeight();
end;
class procedure TGameTickDisplayInfoSingleton.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameTickDisplayInfoSingleton.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameTickDisplayInfoSingleton.abRead_instance: TGameTickDisplayInfoSingleton;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameTickDisplayInfoSingleton.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameTickDisplayInfoSingleton.getInstance: TGameTickDisplayInfoSingleton;
begin
        Exit(TGameTickDisplayInfoSingleton.instance);
end;
    

procedure TGameTickDisplayInfoSingleton.update;
begin
        Self.lastWidth := Self.displayInfoSingleton.getLastWidth();
        Self.lastHeight := Self.displayInfoSingleton.getLastHeight();
        Self.lastHalfWidth := Self.displayInfoSingleton.getLastHalfWidth();
        Self.lastHalfHeight := Self.displayInfoSingleton.getLastHalfHeight();
end;
    

function TGameTickDisplayInfoSingleton.getLastWidth: Integer;
begin
        Exit(Self.lastWidth);
end;
    

function TGameTickDisplayInfoSingleton.getLastHeight: Integer;
begin
        Exit(Self.lastHeight);
end;
    

function TGameTickDisplayInfoSingleton.getLastHalfWidth: Integer;
begin
        Exit(Self.lastHalfWidth);
end;
    

function TGameTickDisplayInfoSingleton.getLastHalfHeight: Integer;
begin
        Exit(Self.lastHalfHeight);
end;

function abConstructTGameTickDisplayInfoSingleton: TObject;
begin
  Result := TGameTickDisplayInfoSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameTickDisplayInfoSingleton, 'org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton', @abConstructTGameTickDisplayInfoSingleton);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameTickDisplayInfoSingleton.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

