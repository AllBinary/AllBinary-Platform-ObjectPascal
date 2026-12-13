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
// package org.allbinary.game.displayable.canvas
unit DemoLimitedCommandTextItemArrayFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CommandTextItemArrayFactory;

type
  {AB:TYPES}
  TDemoLimitedCommandTextItemArrayFactory = class(TObject)
  public
    commandTextItemArrayFactory: TCommandTextItemArrayFactory;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDemoLimitedCommandTextItemArrayFactory;
    class function abRead_instance: TDemoLimitedCommandTextItemArrayFactory; static;
    class property instance: TDemoLimitedCommandTextItemArrayFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TDemoLimitedCommandTextItemArrayFactory; static;
        function getCommandTextItemArrayFactory: TCommandTextItemArrayFactory; virtual;
  end;

implementation
uses
  LimitCommandsVisitor;


{AB:CODE}

procedure TDemoLimitedCommandTextItemArrayFactory.InitFields;
begin
  Self.commandTextItemArrayFactory := TCommandTextItemArrayFactory.Create(TLimitCommandsVisitor.Create());
end;
class procedure TDemoLimitedCommandTextItemArrayFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDemoLimitedCommandTextItemArrayFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDemoLimitedCommandTextItemArrayFactory.abRead_instance: TDemoLimitedCommandTextItemArrayFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TDemoLimitedCommandTextItemArrayFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TDemoLimitedCommandTextItemArrayFactory.getInstance: TDemoLimitedCommandTextItemArrayFactory;
begin
        Exit(TDemoLimitedCommandTextItemArrayFactory.instance);
end;
    

function TDemoLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory: TCommandTextItemArrayFactory;
begin
        Exit(Self.commandTextItemArrayFactory);
end;

function abConstructTDemoLimitedCommandTextItemArrayFactory: TObject;
begin
  Result := TDemoLimitedCommandTextItemArrayFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDemoLimitedCommandTextItemArrayFactory, 'org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory', @abConstructTDemoLimitedCommandTextItemArrayFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDemoLimitedCommandTextItemArrayFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

