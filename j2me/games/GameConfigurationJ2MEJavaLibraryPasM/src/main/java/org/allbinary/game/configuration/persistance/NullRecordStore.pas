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
unit NullRecordStore;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RecordStore;

type
  {AB:TYPES}
  TNullRecordStore = class(TRecordStore)
  public
    class var NULL_RECORD_STORE: TNullRecordStore;
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TNullRecordStore.Create;
begin
  inherited Create;
end;

function abConstructTNullRecordStore: TObject;
begin
  Result := TNullRecordStore.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullRecordStore, 'org.allbinary.game.configuration.persistance.NullRecordStore', @abConstructTNullRecordStore);
  try
  TNullRecordStore.NULL_RECORD_STORE := TNullRecordStore.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.persistance.NullRecordStore', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

