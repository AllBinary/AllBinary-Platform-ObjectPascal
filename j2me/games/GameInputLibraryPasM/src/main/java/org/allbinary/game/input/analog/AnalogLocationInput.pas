// Generated Code Do Not Modify
// package org.allbinary.game.input.analog
unit AnalogLocationInput;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CustomGPoint;

type
  {AB:TYPES}
  TAnalogLocationInput = class(TObject)
  public
    playerId: Integer;
    customGPoint: TCustomGPoint;
    rz: Integer;
    rightTrigger: Integer;
    leftTrigger: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_ANALOG_LOCATION_INPUT: TAnalogLocationInput;
    class function abRead_NULL_ANALOG_LOCATION_INPUT: TAnalogLocationInput; static;
    class property NULL_ANALOG_LOCATION_INPUT: TAnalogLocationInput read abRead_NULL_ANALOG_LOCATION_INPUT;
    procedure InitFields;
        constructor Create(playerId: Integer);
        function getPlayerId: Integer; virtual;
        function getCustomGPoint: TCustomGPoint; virtual;
        function getRz: Integer; virtual;
        procedure setRz(rz: Integer); virtual;
        function getRightTrigger: Integer; virtual;
        procedure setRightTrigger(rightTrigger: Integer); virtual;
        function getLeftTrigger: Integer; virtual;
        procedure setLeftTrigger(leftTrigger: Integer); virtual;
  end;

implementation

{AB:CODE}

procedure TAnalogLocationInput.InitFields;
begin
  
  
  
  
  
end;
class procedure TAnalogLocationInput.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_ANALOG_LOCATION_INPUT := TAnalogLocationInput.Create(-1);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAnalogLocationInput.abRead_NULL_ANALOG_LOCATION_INPUT: TAnalogLocationInput;
begin
  abInitStatics();
  Result := abValue_NULL_ANALOG_LOCATION_INPUT;
end;

    

constructor TAnalogLocationInput.Create(playerId: Integer);
begin
    inherited Create;
    InitFields;
        Self.playerId := playerId;
        Self.customGPoint := TCustomGPoint.Create(0, 0, 0);
end;
    

function TAnalogLocationInput.getPlayerId: Integer;
begin
        Exit(Self.playerId);
end;
    

function TAnalogLocationInput.getCustomGPoint: TCustomGPoint;
begin
        Exit(Self.customGPoint);
end;
    

function TAnalogLocationInput.getRz: Integer;
begin
        Exit(Self.rz);
end;
    

procedure TAnalogLocationInput.setRz(rz: Integer);
begin
        Self.rz := rz;
end;
    

function TAnalogLocationInput.getRightTrigger: Integer;
begin
        Exit(Self.rightTrigger);
end;
    

procedure TAnalogLocationInput.setRightTrigger(rightTrigger: Integer);
begin
        Self.rightTrigger := rightTrigger;
end;
    

function TAnalogLocationInput.getLeftTrigger: Integer;
begin
        Exit(Self.leftTrigger);
end;
    

procedure TAnalogLocationInput.setLeftTrigger(leftTrigger: Integer);
begin
        Self.leftTrigger := leftTrigger;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAnalogLocationInput, 'org.allbinary.game.input.analog.AnalogLocationInput', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAnalogLocationInput.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.analog.AnalogLocationInput', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

