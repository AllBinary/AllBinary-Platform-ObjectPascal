// Generated Code Do Not Modify
// package org.allbinary.graph
unit E;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TE = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_e: TE;
    class function abRead_e: TE; static;
    class property e: TE read abRead_e;
    constructor Create;
        function newInstance: TE; virtual;
  end;

implementation

{AB:CODE}
class procedure TE.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_e := TE.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TE.abRead_e: TE;
begin
  abInitStatics();
  Result := abValue_e;
end;


constructor TE.Create;
begin
  inherited Create;
end;
    

function TE.newInstance: TE;
begin
        Exit(TE.e);
end;

function abConstructTE: TObject;
begin
  Result := TE.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TE, 'org.allbinary.graph.E', @abConstructTE);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TE.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graph.E', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

