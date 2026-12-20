{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
  
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
  
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
  
  Created By: Travis Berthelot 
   
}
// Generated Code Do Not Modify
// package org.allbinary.logic.io
unit NullReader;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TNullReader = class(TReader)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_READER: TNullReader;
    class function abRead_NULL_READER: TNullReader; static;
    class property NULL_READER: TNullReader read abRead_NULL_READER;
    constructor Create;
        function read: Integer; overload; override;
        function read(cbuf: TArray<WideChar>; off: Integer; len: Integer): Integer; overload; override;
        function ready: Boolean; override;
        function skip(n: Int64): Int64; override;
        procedure close; override;
  end;

implementation

{AB:CODE}
class procedure TNullReader.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_READER := TNullReader.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullReader.abRead_NULL_READER: TNullReader;
begin
  abInitStatics();
  Result := abValue_NULL_READER;
end;


constructor TNullReader.Create;
begin
  inherited Create;
end;
    

// throws IOException
function TNullReader.read: Integer;
begin
        Exit(-1);
end;
    

// throws IOException
function TNullReader.read(cbuf: TArray<WideChar>; off: Integer; len: Integer): Integer;
begin
        Exit(-1);
end;
    

// throws IOException
function TNullReader.ready: Boolean;
begin
        Exit(False);
end;
    

// throws IOException
function TNullReader.skip(n: Int64): Int64;
begin
        Exit(0);
end;
    

procedure TNullReader.close;
begin
end;

function abConstructTNullReader: TObject;
begin
  Result := TNullReader.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullReader, 'org.allbinary.logic.io.NullReader', @abConstructTNullReader);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullReader.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.NullReader', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

