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
// package org.allbinary.game.displayable.canvas
unit NullWaitGameRunnable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameRunnable;

type
  {AB:TYPES}
  TNullWaitGameRunnable = class(TGameRunnable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameRunnable;
    class function abRead_instance: TGameRunnable; static;
    class property instance: TGameRunnable read abRead_instance;
    constructor Create;
        class function getInstance: TGameRunnable; static;
  end;

implementation

{AB:CODE}
class procedure TNullWaitGameRunnable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNullWaitGameRunnable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullWaitGameRunnable.abRead_instance: TGameRunnable;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TNullWaitGameRunnable.Create;
begin
  inherited Create;
end;
    

class function TNullWaitGameRunnable.getInstance: TGameRunnable;
begin
        Exit(TNullWaitGameRunnable.instance);
end;

function abConstructTNullWaitGameRunnable: TObject;
begin
  Result := TNullWaitGameRunnable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullWaitGameRunnable, 'org.allbinary.game.displayable.canvas.NullWaitGameRunnable', @abConstructTNullWaitGameRunnable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullWaitGameRunnable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.NullWaitGameRunnable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

