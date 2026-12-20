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
// package org.allbinary.game
unit NullIntermissionEnableListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, IntermissionEnableListenerInterface;

type
  {AB:TYPES}
  TNullIntermissionEnableListener = class(TInterfacedObject, IIntermissionEnableListenerInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: IIntermissionEnableListenerInterface;
    class function abRead_SINGLETON: IIntermissionEnableListenerInterface; static;
    class property SINGLETON: IIntermissionEnableListenerInterface read abRead_SINGLETON;
    function JavaObject: TObject;
        class function getInstance: IIntermissionEnableListenerInterface; static;
        constructor Create;
        procedure notifyIntermission(enable: Boolean); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullIntermissionEnableListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNullIntermissionEnableListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullIntermissionEnableListener.abRead_SINGLETON: IIntermissionEnableListenerInterface;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


function TNullIntermissionEnableListener.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TNullIntermissionEnableListener.getInstance: IIntermissionEnableListenerInterface;
begin
        Exit(TNullIntermissionEnableListener.SINGLETON);
end;
    

constructor TNullIntermissionEnableListener.Create;
begin
    inherited Create;
end;
    

procedure TNullIntermissionEnableListener.notifyIntermission(enable: Boolean);
begin
end;

function abConstructTNullIntermissionEnableListener: TObject;
begin
  Result := TNullIntermissionEnableListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullIntermissionEnableListener, 'org.allbinary.game.NullIntermissionEnableListener', @abConstructTNullIntermissionEnableListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullIntermissionEnableListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.NullIntermissionEnableListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

