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
// package org.allbinary.android.view
unit AllBinaryRenderer;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAllBinaryRenderer = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAllBinaryRenderer;
    class function abRead_instance: TAllBinaryRenderer; static;
    class property instance: TAllBinaryRenderer read abRead_instance;
    constructor Create;
        class function getInstance: TAllBinaryRenderer; static;
        procedure setRunnable(runnable: IRunnable); virtual;
        procedure clearRunnable; virtual;
  end;

implementation

{AB:CODE}
class procedure TAllBinaryRenderer.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAllBinaryRenderer.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAllBinaryRenderer.abRead_instance: TAllBinaryRenderer;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAllBinaryRenderer.Create;
begin
  inherited Create;
end;
    

class function TAllBinaryRenderer.getInstance: TAllBinaryRenderer;
begin
        Exit(TAllBinaryRenderer.instance);
end;
    

procedure TAllBinaryRenderer.setRunnable(runnable: IRunnable);
begin
end;
    

procedure TAllBinaryRenderer.clearRunnable;
begin
end;

function abConstructTAllBinaryRenderer: TObject;
begin
  Result := TAllBinaryRenderer.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAllBinaryRenderer, 'org.allbinary.android.view.AllBinaryRenderer', @abConstructTAllBinaryRenderer);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAllBinaryRenderer.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.android.view.AllBinaryRenderer', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

