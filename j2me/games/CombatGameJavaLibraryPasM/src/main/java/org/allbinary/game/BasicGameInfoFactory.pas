// Generated Code Do Not Modify
// package org.allbinary.game
unit BasicGameInfoFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBasicGameInfoFactory = class(TObject)
  public
    currentReleaseIndex: Integer;
    currentDestroyIndex: Integer;
    total: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TBasicGameInfoFactory;
    class function abRead_SINGLETON: TBasicGameInfoFactory; static;
    class property SINGLETON: TBasicGameInfoFactory read abRead_SINGLETON;
    procedure InitFields;
        class function getInstance: TBasicGameInfoFactory; static;
        constructor Create;
        procedure init(total: Integer); virtual;
        function isPeaked: Boolean; virtual;
        function howManyLeft: Integer; virtual;
  end;

implementation

{AB:CODE}

procedure TBasicGameInfoFactory.InitFields;
begin
  
  
  
end;
class procedure TBasicGameInfoFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TBasicGameInfoFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicGameInfoFactory.abRead_SINGLETON: TBasicGameInfoFactory;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TBasicGameInfoFactory.getInstance: TBasicGameInfoFactory;
begin
        Exit(TBasicGameInfoFactory.SINGLETON);
end;
    

constructor TBasicGameInfoFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

procedure TBasicGameInfoFactory.init(total: Integer);
begin
        Self.currentReleaseIndex := 0;
        Self.currentDestroyIndex := 0;
        Self.total := total;
end;
    

function TBasicGameInfoFactory.isPeaked: Boolean;
begin
        if (Self.currentDestroyIndex) >= (Self.total) then begin
            Exit(True);
        end else begin
            Exit(False);
        end;
end;
    

function TBasicGameInfoFactory.howManyLeft: Integer;
begin
        Exit((Self.total) - (Self.currentDestroyIndex));
end;

function abConstructTBasicGameInfoFactory: TObject;
begin
  Result := TBasicGameInfoFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicGameInfoFactory, 'org.allbinary.game.BasicGameInfoFactory', @abConstructTBasicGameInfoFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicGameInfoFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.BasicGameInfoFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

