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
// package org.allbinary.graphics.displayable.command
unit MyCommandsFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Command;

type
  {AB:TYPES}
  TMyCommandsFactory = class(TObject)
  public
    NO_COMMAND: TCommand;
    GAUGE_CHANGE: TCommand;
    SET_DISPLAYABLE: TCommand;
    PAUSE_COMMAND: TCommand;
    RESUME_COMMAND: TCommand;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMyCommandsFactory;
    class function abRead_instance: TMyCommandsFactory; static;
    class property instance: TMyCommandsFactory read abRead_instance;
    procedure InitFields;
        class function getInstance: TMyCommandsFactory; static;
        constructor Create;
  end;

implementation
uses
  StringUtil;


{AB:CODE}

procedure TMyCommandsFactory.InitFields;
begin
  Self.NO_COMMAND := TCommand.Create(TStringUtil.getInstance().EMPTY_STRING, TStringUtil.getInstance().EMPTY_STRING, -1, -1);
  Self.GAUGE_CHANGE := TCommand.Create('GAUGE_CHANGE', TStringUtil.getInstance().EMPTY_STRING, TCommand.ITEM, 1);
  Self.SET_DISPLAYABLE := TCommand.Create('Display', TStringUtil.getInstance().EMPTY_STRING, TCommand.SCREEN, 2);
  Self.PAUSE_COMMAND := TCommand.Create('Pause', TStringUtil.getInstance().EMPTY_STRING, TCommand.SCREEN, 0);
  Self.RESUME_COMMAND := TCommand.Create('Resume', TStringUtil.getInstance().EMPTY_STRING, TCommand.SCREEN, 0);
end;
class procedure TMyCommandsFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMyCommandsFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMyCommandsFactory.abRead_instance: TMyCommandsFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TMyCommandsFactory.getInstance: TMyCommandsFactory;
begin
        Exit(TMyCommandsFactory.instance);
end;
    

constructor TMyCommandsFactory.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTMyCommandsFactory: TObject;
begin
  Result := TMyCommandsFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMyCommandsFactory, 'org.allbinary.graphics.displayable.command.MyCommandsFactory', @abConstructTMyCommandsFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMyCommandsFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.command.MyCommandsFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

