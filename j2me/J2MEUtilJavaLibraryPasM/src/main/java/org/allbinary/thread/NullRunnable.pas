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
// package org.allbinary.thread
unit NullRunnable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ARunnable;

type
  {AB:TYPES}
  TNullRunnable = class(TARunnable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNullRunnable;
    class function abRead_instance: TNullRunnable; static;
    class property instance: TNullRunnable read abRead_instance;
        class function getInstance: TNullRunnable; static;
        constructor Create;
  end;

implementation
uses
  JsType, JsMethod, JsConstructor;


{AB:CODE}
class procedure TNullRunnable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNullRunnable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullRunnable.abRead_instance: TNullRunnable;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TNullRunnable.getInstance: TNullRunnable;
begin
        Exit(TNullRunnable.instance);
end;
    

constructor TNullRunnable.Create;
begin
    inherited Create;
end;

function abConstructTNullRunnable: TObject;
begin
  Result := TNullRunnable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullRunnable, 'org.allbinary.thread.NullRunnable', @abConstructTNullRunnable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullRunnable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.thread.NullRunnable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

