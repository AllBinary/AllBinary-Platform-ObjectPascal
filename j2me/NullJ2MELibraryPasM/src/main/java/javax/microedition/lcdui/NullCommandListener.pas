// Generated Code Do Not Modify
// package javax.microedition.lcdui
unit NullCommandListener;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Command, Displayable, CommandListener;

type
  {AB:TYPES}
  TNullCommandListener = class(TInterfacedObject, ICommandListener)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_COMMAND_LISTENER: TNullCommandListener;
    class function abRead_NULL_COMMAND_LISTENER: TNullCommandListener; static;
    class property NULL_COMMAND_LISTENER: TNullCommandListener read abRead_NULL_COMMAND_LISTENER;
    function JavaObject: TObject;
    constructor Create;
        procedure commandAction(c: TCommand; d: TDisplayable); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullCommandListener.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_COMMAND_LISTENER := TNullCommandListener.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullCommandListener.abRead_NULL_COMMAND_LISTENER: TNullCommandListener;
begin
  abInitStatics();
  Result := abValue_NULL_COMMAND_LISTENER;
end;


function TNullCommandListener.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullCommandListener.Create;
begin
  inherited Create;
end;
    

procedure TNullCommandListener.commandAction(c: TCommand; d: TDisplayable);
begin
end;

function abConstructTNullCommandListener: TObject;
begin
  Result := TNullCommandListener.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullCommandListener, 'javax.microedition.lcdui.NullCommandListener', @abConstructTNullCommandListener);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullCommandListener.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('javax.microedition.lcdui.NullCommandListener', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

