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
// package org.allbinary.content
unit CommandUriAction;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Command, LogUtil;

type
  {AB:TYPES}
  TCommandUriAction = class(TObject)
  public
    logUtil: TLogUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCommandUriAction;
    class function abRead_instance: TCommandUriAction; static;
    class property instance: TCommandUriAction read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCommandUriAction; static;
        procedure add(command_: TCommand; url: string); virtual;
        procedure process(command_: TCommand); virtual;
  end;

implementation

{AB:CODE}

procedure TCommandUriAction.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;
class procedure TCommandUriAction.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCommandUriAction.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCommandUriAction.abRead_instance: TCommandUriAction;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCommandUriAction.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCommandUriAction.getInstance: TCommandUriAction;
begin
        Exit(TCommandUriAction.instance);
end;
    

procedure TCommandUriAction.add(command_: TCommand; url: string);
begin
end;
    

procedure TCommandUriAction.process(command_: TCommand);
begin
end;

function abConstructTCommandUriAction: TObject;
begin
  Result := TCommandUriAction.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCommandUriAction, 'org.allbinary.content.CommandUriAction', @abConstructTCommandUriAction);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCommandUriAction.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.content.CommandUriAction', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

