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
// package org.allbinary.logic.math
unit ScaleFactorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TScaleFactorFactory = class(TObject)
  public
    DEFAULT_SCALE_FACTOR: Integer;
    DEFAULT_SCALE_VALUE: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TScaleFactorFactory;
    class function abRead_instance: TScaleFactorFactory; static;
    class property instance: TScaleFactorFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TScaleFactorFactory; static;
  end;

implementation

{AB:CODE}

procedure TScaleFactorFactory.InitFields;
begin
  Self.DEFAULT_SCALE_FACTOR := 10;
  Self.DEFAULT_SCALE_VALUE := 1024;
end;
class procedure TScaleFactorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TScaleFactorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TScaleFactorFactory.abRead_instance: TScaleFactorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TScaleFactorFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TScaleFactorFactory.getInstance: TScaleFactorFactory;
begin
        Exit(TScaleFactorFactory.instance);
end;

function abConstructTScaleFactorFactory: TObject;
begin
  Result := TScaleFactorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScaleFactorFactory, 'org.allbinary.logic.math.ScaleFactorFactory', @abConstructTScaleFactorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TScaleFactorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.math.ScaleFactorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

