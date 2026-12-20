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
// package org.allbinary.game.health
unit NullHealthListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, HealthListenerInterface;

type
  {AB:TYPES}
  TNullHealthListener = class(TInterfacedObject, IHealthListenerInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_HEALTH_LISTENER: TNullHealthListener;
    class function abRead_NULL_HEALTH_LISTENER: TNullHealthListener; static;
    class property NULL_HEALTH_LISTENER: TNullHealthListener read abRead_NULL_HEALTH_LISTENER;
    function JavaObject: TObject;
    constructor Create;
        procedure onHealthChange; virtual;
  end;

implementation

{AB:CODE}
class procedure TNullHealthListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_HEALTH_LISTENER := TNullHealthListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullHealthListener.abRead_NULL_HEALTH_LISTENER: TNullHealthListener;
begin
  abInitStatics();
  Result := abValue_NULL_HEALTH_LISTENER;
end;


function TNullHealthListener.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullHealthListener.Create;
begin
  inherited Create;
end;
    

procedure TNullHealthListener.onHealthChange;
begin
end;

function abConstructTNullHealthListener: TObject;
begin
  Result := TNullHealthListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullHealthListener, 'org.allbinary.game.health.NullHealthListener', @abConstructTNullHealthListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullHealthListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.health.NullHealthListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

