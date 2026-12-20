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
// package org.allbinary.logic.util.event
unit EventStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TEventStrings = class(TObject)
  public
    PERFORMANCE_MESSAGE: string;
    TOTAL_LISTENERS: string;
    LISTENER_LABEL: string;
    FIRE_EVENT: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TEventStrings;
    class function abRead_instance: TEventStrings; static;
    class property instance: TEventStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TEventStrings; static;
  end;

implementation

{AB:CODE}

procedure TEventStrings.InitFields;
begin
  Self.PERFORMANCE_MESSAGE := 'Use Custom onEvent Methods for needed optimization';
  Self.TOTAL_LISTENERS := 'Total Listeners: ';
  Self.LISTENER_LABEL := ' Listener: ';
  Self.FIRE_EVENT := 'fireEvent';
end;
class procedure TEventStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TEventStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TEventStrings.abRead_instance: TEventStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TEventStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TEventStrings.getInstance: TEventStrings;
begin
        Exit(TEventStrings.instance);
end;

function abConstructTEventStrings: TObject;
begin
  Result := TEventStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TEventStrings, 'org.allbinary.logic.util.event.EventStrings', @abConstructTEventStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TEventStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.util.event.EventStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

