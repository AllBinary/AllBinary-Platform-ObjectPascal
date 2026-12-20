{
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
unit ProgressEndListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TProgressEndListener = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TProgressEndListener;
    class function abRead_instance: TProgressEndListener; static;
    class property instance: TProgressEndListener read abRead_instance;
    constructor Create;
        procedure onEndEvent; virtual;
  end;

implementation

{AB:CODE}
class procedure TProgressEndListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TProgressEndListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TProgressEndListener.abRead_instance: TProgressEndListener;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TProgressEndListener.Create;
begin
  inherited Create;
end;
    

procedure TProgressEndListener.onEndEvent;
begin
end;

function abConstructTProgressEndListener: TObject;
begin
  Result := TProgressEndListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TProgressEndListener, 'org.allbinary.graphics.canvas.transition.progress.ProgressEndListener', @abConstructTProgressEndListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TProgressEndListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.canvas.transition.progress.ProgressEndListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

