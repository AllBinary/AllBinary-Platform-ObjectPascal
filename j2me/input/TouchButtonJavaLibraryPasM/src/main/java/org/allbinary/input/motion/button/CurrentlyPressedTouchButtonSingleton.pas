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
// package org.allbinary.input.motion.button
unit CurrentlyPressedTouchButtonSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, TouchButtonInput;

type
  {AB:TYPES}
  TCurrentlyPressedTouchButtonSingleton = class(TObject)
  public
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCurrentlyPressedTouchButtonSingleton;
    class function abRead_instance: TCurrentlyPressedTouchButtonSingleton; static;
    class property instance: TCurrentlyPressedTouchButtonSingleton read abRead_instance;
    procedure InitFields;
        class function getInstance: TCurrentlyPressedTouchButtonSingleton; static;
        constructor Create;
        function size: Integer; virtual;
        function removeAt(index: Integer): TTouchButtonInput; virtual;
        function remove(touchButtonInput_: TTouchButtonInput): Boolean; virtual;
        function get(index: Integer): TTouchButtonInput; virtual;
        function contains(touchButtonInput_: TTouchButtonInput): Boolean; virtual;
        procedure add(touchButtonInput_: TTouchButtonInput); virtual;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TCurrentlyPressedTouchButtonSingleton.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
end;
class procedure TCurrentlyPressedTouchButtonSingleton.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCurrentlyPressedTouchButtonSingleton.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCurrentlyPressedTouchButtonSingleton.abRead_instance: TCurrentlyPressedTouchButtonSingleton;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TCurrentlyPressedTouchButtonSingleton.getInstance: TCurrentlyPressedTouchButtonSingleton;
begin
        Exit(TCurrentlyPressedTouchButtonSingleton.instance);
end;
    

constructor TCurrentlyPressedTouchButtonSingleton.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TCurrentlyPressedTouchButtonSingleton.size: Integer;
begin
        Exit(Self.list.size());
end;
    

function TCurrentlyPressedTouchButtonSingleton.removeAt(index: Integer): TTouchButtonInput;
begin
        Exit(TTouchButtonInput(TJava.ToObject(Self.list.removeAt(index))));
end;
    

function TCurrentlyPressedTouchButtonSingleton.remove(touchButtonInput_: TTouchButtonInput): Boolean;
begin
        Exit(Self.list.remove(touchButtonInput_));
end;
    

function TCurrentlyPressedTouchButtonSingleton.get(index: Integer): TTouchButtonInput;
begin
        Exit(TTouchButtonInput(TJava.ToObject(Self.list.objectArray[index])));
end;
    

function TCurrentlyPressedTouchButtonSingleton.contains(touchButtonInput_: TTouchButtonInput): Boolean;
begin
        Exit(Self.list.contains(TJava.Box(touchButtonInput_)));
end;
    

procedure TCurrentlyPressedTouchButtonSingleton.add(touchButtonInput_: TTouchButtonInput);
begin
        Self.list.add(TJava.Box(touchButtonInput_));
end;

function abConstructTCurrentlyPressedTouchButtonSingleton: TObject;
begin
  Result := TCurrentlyPressedTouchButtonSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCurrentlyPressedTouchButtonSingleton, 'org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton', @abConstructTCurrentlyPressedTouchButtonSingleton);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCurrentlyPressedTouchButtonSingleton.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

