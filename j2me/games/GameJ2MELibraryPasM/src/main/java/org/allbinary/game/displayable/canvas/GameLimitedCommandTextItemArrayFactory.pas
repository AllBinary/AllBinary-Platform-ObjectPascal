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
unit GameLimitedCommandTextItemArrayFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CommandTextItemArrayFactory;

type
  {AB:TYPES}
  TGameLimitedCommandTextItemArrayFactory = class(TObject)
  public
    commandTextItemArrayFactory: TCommandTextItemArrayFactory;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameLimitedCommandTextItemArrayFactory;
    class function abRead_instance: TGameLimitedCommandTextItemArrayFactory; static;
    class property instance: TGameLimitedCommandTextItemArrayFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameLimitedCommandTextItemArrayFactory; static;
        function getCommandTextItemArrayFactory: TCommandTextItemArrayFactory; virtual;
  end;

implementation
uses
  LimitCommandsVisitor;


{AB:CODE}

procedure TGameLimitedCommandTextItemArrayFactory.InitFields;
begin
  Self.commandTextItemArrayFactory := TCommandTextItemArrayFactory.Create(TLimitCommandsVisitor.Create());
end;
class procedure TGameLimitedCommandTextItemArrayFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameLimitedCommandTextItemArrayFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameLimitedCommandTextItemArrayFactory.abRead_instance: TGameLimitedCommandTextItemArrayFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameLimitedCommandTextItemArrayFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameLimitedCommandTextItemArrayFactory.getInstance: TGameLimitedCommandTextItemArrayFactory;
begin
        Exit(TGameLimitedCommandTextItemArrayFactory.instance);
end;
    

function TGameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory: TCommandTextItemArrayFactory;
begin
        Exit(Self.commandTextItemArrayFactory);
end;

function abConstructTGameLimitedCommandTextItemArrayFactory: TObject;
begin
  Result := TGameLimitedCommandTextItemArrayFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameLimitedCommandTextItemArrayFactory, 'org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory', @abConstructTGameLimitedCommandTextItemArrayFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameLimitedCommandTextItemArrayFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

