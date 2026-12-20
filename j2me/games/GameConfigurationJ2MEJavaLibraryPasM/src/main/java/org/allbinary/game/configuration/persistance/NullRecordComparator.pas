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
// package org.allbinary.game.configuration.persistance
unit NullRecordComparator;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RecordComparator;

type
  {AB:TYPES}
  TNullRecordComparator = class(TInterfacedObject, IRecordComparator)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_RECORD_COMPARATOR: TNullRecordComparator;
    class function abRead_NULL_RECORD_COMPARATOR: TNullRecordComparator; static;
    class property NULL_RECORD_COMPARATOR: TNullRecordComparator read abRead_NULL_RECORD_COMPARATOR;
    function JavaObject: TObject;
    constructor Create;
        function compare(rec1: TArray<ShortInt>; rec2: TArray<ShortInt>): Integer; virtual;
  end;

implementation

{AB:CODE}
class procedure TNullRecordComparator.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_RECORD_COMPARATOR := TNullRecordComparator.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullRecordComparator.abRead_NULL_RECORD_COMPARATOR: TNullRecordComparator;
begin
  abInitStatics();
  Result := abValue_NULL_RECORD_COMPARATOR;
end;


function TNullRecordComparator.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullRecordComparator.Create;
begin
  inherited Create;
end;
    

function TNullRecordComparator.compare(rec1: TArray<ShortInt>; rec2: TArray<ShortInt>): Integer;
begin
        Exit(0);
end;

function abConstructTNullRecordComparator: TObject;
begin
  Result := TNullRecordComparator.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullRecordComparator, 'org.allbinary.game.configuration.persistance.NullRecordComparator', @abConstructTNullRecordComparator);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullRecordComparator.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.persistance.NullRecordComparator', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

