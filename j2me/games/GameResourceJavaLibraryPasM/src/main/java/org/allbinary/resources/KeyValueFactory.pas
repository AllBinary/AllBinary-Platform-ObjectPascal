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
// package org.allbinary.resources
unit KeyValueFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABHashtable;

type
  {AB:TYPES}
  TKeyValueFactory = class(TObject)
  public
    MAP: TABHashtable<TObject, TObject>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TKeyValueFactory;
    class function abRead_instance: TKeyValueFactory; static;
    class property instance: TKeyValueFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TKeyValueFactory; static;
        function get(key: string): string; virtual;
  end;

implementation
uses
  StdUtil;


{AB:CODE}

procedure TKeyValueFactory.InitFields;
begin
  Self.MAP := TStdUtil.getInstance().createHashtable();
end;
class procedure TKeyValueFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TKeyValueFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TKeyValueFactory.abRead_instance: TKeyValueFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TKeyValueFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TKeyValueFactory.getInstance: TKeyValueFactory;
begin
        Exit(TKeyValueFactory.instance);
end;
    

function TKeyValueFactory.get(key: string): string;
begin
        if not (Self.MAP.containsKey(TJava.Box(TJava.Box(key)))) then begin
            Exit(key);
        end;
        Exit(TJava.UnboxString(TJava.ToObject(Self.MAP.get(TJava.Box(TJava.Box(key))))));
end;

function abConstructTKeyValueFactory: TObject;
begin
  Result := TKeyValueFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TKeyValueFactory, 'org.allbinary.resources.KeyValueFactory', @abConstructTKeyValueFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TKeyValueFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.resources.KeyValueFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

