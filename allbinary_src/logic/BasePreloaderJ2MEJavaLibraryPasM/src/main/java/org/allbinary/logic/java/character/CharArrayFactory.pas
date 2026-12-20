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
// package org.allbinary.logic.java.character
unit CharArrayFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TCharArrayFactory = class(TObject)
  public
    zeroCharArray: TArray<WideChar>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCharArrayFactory;
    class function abRead_instance: TCharArrayFactory; static;
    class property instance: TCharArrayFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCharArrayFactory; static;
        function getZeroCharArray: TArray<WideChar>; virtual;
  end;

implementation

{AB:CODE}

procedure TCharArrayFactory.InitFields;
begin
  Self.zeroCharArray := nil;
end;
class procedure TCharArrayFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCharArrayFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCharArrayFactory.abRead_instance: TCharArrayFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCharArrayFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCharArrayFactory.getInstance: TCharArrayFactory;
begin
        Exit(TCharArrayFactory.instance);
end;
    

function TCharArrayFactory.getZeroCharArray: TArray<WideChar>;
begin
        Exit(Self.zeroCharArray);
end;

function abConstructTCharArrayFactory: TObject;
begin
  Result := TCharArrayFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCharArrayFactory, 'org.allbinary.logic.java.character.CharArrayFactory', @abConstructTCharArrayFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCharArrayFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.java.character.CharArrayFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

