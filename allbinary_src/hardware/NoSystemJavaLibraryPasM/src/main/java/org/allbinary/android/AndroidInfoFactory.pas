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
// package org.allbinary.android
unit AndroidInfoFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAndroidInfoFactory = class(TObject)
  public
    version: Integer;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAndroidInfoFactory;
    class function abRead_instance: TAndroidInfoFactory; static;
    class property instance: TAndroidInfoFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TAndroidInfoFactory; static;
        function getVersion: Integer; virtual;
  end;

implementation

{AB:CODE}

procedure TAndroidInfoFactory.InitFields;
begin
  Self.version := 8;
end;
class procedure TAndroidInfoFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAndroidInfoFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAndroidInfoFactory.abRead_instance: TAndroidInfoFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAndroidInfoFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TAndroidInfoFactory.getInstance: TAndroidInfoFactory;
begin
        Exit(TAndroidInfoFactory.instance);
end;
    

function TAndroidInfoFactory.getVersion: Integer;
begin
        Exit(Self.version);
end;

function abConstructTAndroidInfoFactory: TObject;
begin
  Result := TAndroidInfoFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAndroidInfoFactory, 'org.allbinary.android.AndroidInfoFactory', @abConstructTAndroidInfoFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAndroidInfoFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.android.AndroidInfoFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

