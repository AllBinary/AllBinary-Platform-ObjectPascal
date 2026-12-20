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
// package org.allbinary.logic.util.event
unit AllBinaryEventObject;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAllBinaryEventObject = class(TObject)
  public
    source: TObject;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_EVENT: TAllBinaryEventObject;
    class function abRead_NULL_EVENT: TAllBinaryEventObject; static;
    class property NULL_EVENT: TAllBinaryEventObject read abRead_NULL_EVENT;
    procedure InitFields;
        constructor Create(anyType: TObject);
        function getSource: TObject; virtual;
        procedure setSource(source: TObject); virtual;
  end;

implementation
uses
  JsType, NullUtil, JsMethod, JsConstructor, JsProperty;


{AB:CODE}

procedure TAllBinaryEventObject.InitFields;
begin
  
end;
class procedure TAllBinaryEventObject.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_EVENT := TAllBinaryEventObject.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT));
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAllBinaryEventObject.abRead_NULL_EVENT: TAllBinaryEventObject;
begin
  abInitStatics();
  Result := abValue_NULL_EVENT;
end;

    

constructor TAllBinaryEventObject.Create(anyType: TObject);
begin
    inherited Create;
    InitFields;
        Self.source := TJava.Box(anyType);
end;
    

function TAllBinaryEventObject.getSource: TObject;
begin
        Exit(TJava.Box(Self.source));
end;
    

procedure TAllBinaryEventObject.setSource(source: TObject);
begin
        Self.source := TJava.Box(source);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAllBinaryEventObject, 'org.allbinary.logic.util.event.AllBinaryEventObject', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAllBinaryEventObject.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.util.event.AllBinaryEventObject', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

