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
// package org.allbinary.logic.system.hardware
unit HardwareFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, OperatingSystemInterface, HardwareInterface;

type
  {AB:TYPES}
  THardwareFactory = class(TObject)
  public
    SINGLETON: IHardwareInterface;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: THardwareFactory;
    class function abRead_instance: THardwareFactory; static;
    class property instance: THardwareFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: THardwareFactory; overload; static;
        constructor Create;
        function getInstance(os: IOperatingSystemInterface): IHardwareInterface; overload; virtual;
  end;

implementation
uses
  NoHardware;


{AB:CODE}

procedure THardwareFactory.InitFields;
begin
  Self.SINGLETON := TNoHardware.getInstance();
end;
class procedure THardwareFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := THardwareFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function THardwareFactory.abRead_instance: THardwareFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function THardwareFactory.getInstance: THardwareFactory;
begin
        Exit(THardwareFactory.instance);
end;
    

constructor THardwareFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

// throws Exception
function THardwareFactory.getInstance(os: IOperatingSystemInterface): IHardwareInterface;
begin
        try
            Exit(Self.SINGLETON);
        except
            on e: SysUtils.Exception do begin
            raise;
            end;
        end;
end;

function abConstructTHardwareFactory: TObject;
begin
  Result := THardwareFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(THardwareFactory, 'org.allbinary.logic.system.hardware.HardwareFactory', @abConstructTHardwareFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}THardwareFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.hardware.HardwareFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

