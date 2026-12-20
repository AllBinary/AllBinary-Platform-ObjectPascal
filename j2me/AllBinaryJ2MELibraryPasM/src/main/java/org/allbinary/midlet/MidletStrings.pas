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
// package org.allbinary.midlet
unit MidletStrings;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TMidletStrings = class(TObject)
  public
    COMMAND_ACTION: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMidletStrings;
    class function abRead_instance: TMidletStrings; static;
    class property instance: TMidletStrings read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TMidletStrings; static;
  end;

implementation

{AB:CODE}

procedure TMidletStrings.InitFields;
begin
  Self.COMMAND_ACTION := 'commandAction';
end;
class procedure TMidletStrings.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMidletStrings.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMidletStrings.abRead_instance: TMidletStrings;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TMidletStrings.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TMidletStrings.getInstance: TMidletStrings;
begin
        Exit(TMidletStrings.instance);
end;

function abConstructTMidletStrings: TObject;
begin
  Result := TMidletStrings.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMidletStrings, 'org.allbinary.midlet.MidletStrings', @abConstructTMidletStrings);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMidletStrings.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.midlet.MidletStrings', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

