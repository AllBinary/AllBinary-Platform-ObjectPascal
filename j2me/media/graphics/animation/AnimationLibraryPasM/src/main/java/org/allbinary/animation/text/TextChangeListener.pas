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
// package org.allbinary.animation.text
unit TextChangeListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TTextChangeListener = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTextChangeListener;
    class function abRead_instance: TTextChangeListener; static;
    class property instance: TTextChangeListener read abRead_instance;
    constructor Create;
        class function getInstance: TTextChangeListener; static;
        procedure onMeasure; virtual;
  end;

implementation

{AB:CODE}
class procedure TTextChangeListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTextChangeListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTextChangeListener.abRead_instance: TTextChangeListener;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TTextChangeListener.Create;
begin
  inherited Create;
end;
    

class function TTextChangeListener.getInstance: TTextChangeListener;
begin
        Exit(TTextChangeListener.instance);
end;
    

procedure TTextChangeListener.onMeasure;
begin
end;

function abConstructTTextChangeListener: TObject;
begin
  Result := TTextChangeListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTextChangeListener, 'org.allbinary.animation.text.TextChangeListener', @abConstructTTextChangeListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTextChangeListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.animation.text.TextChangeListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

