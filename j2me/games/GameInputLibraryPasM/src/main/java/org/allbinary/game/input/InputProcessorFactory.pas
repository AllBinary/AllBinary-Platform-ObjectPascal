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
// package org.allbinary.game.input
unit InputProcessorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, InputProcessor;

type
  {AB:TYPES}
  TInputProcessorFactory = class(TObject)
  public
    inputProcessor: TInputProcessor;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TInputProcessorFactory;
    class function abRead_instance: TInputProcessorFactory; static;
    class property instance: TInputProcessorFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TInputProcessorFactory; static;
        function getInputProcessor: TInputProcessor; virtual;
  end;

implementation

{AB:CODE}

procedure TInputProcessorFactory.InitFields;
begin
  Self.inputProcessor := TInputProcessor.Create();
end;
class procedure TInputProcessorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TInputProcessorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TInputProcessorFactory.abRead_instance: TInputProcessorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TInputProcessorFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TInputProcessorFactory.getInstance: TInputProcessorFactory;
begin
        Exit(TInputProcessorFactory.instance);
end;
    

function TInputProcessorFactory.getInputProcessor: TInputProcessor;
begin
        Exit(Self.inputProcessor);
end;

function abConstructTInputProcessorFactory: TObject;
begin
  Result := TInputProcessorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TInputProcessorFactory, 'org.allbinary.game.input.InputProcessorFactory', @abConstructTInputProcessorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TInputProcessorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.InputProcessorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

