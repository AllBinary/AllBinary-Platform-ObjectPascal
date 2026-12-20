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
// package org.allbinary.logic.io
unit DataOutputStreamFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AbFile, AbDataOutputStream;

type
  {AB:TYPES}
  TDataOutputStreamFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TDataOutputStreamFactory;
    class function abRead_instance: TDataOutputStreamFactory; static;
    class property instance: TDataOutputStreamFactory read abRead_instance;
    constructor Create;
        class function getInstance: TDataOutputStreamFactory; overload; static;
        function getInstanceForAbFile(file_: TAbFile): TAbDataOutputStream; virtual;
        function getInstance(filePath: string; fileName: string): TAbDataOutputStream; overload; virtual;
  end;

implementation
uses
  AbFileOutputStream, FileStreamFactory;


{AB:CODE}
class procedure TDataOutputStreamFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TDataOutputStreamFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TDataOutputStreamFactory.abRead_instance: TDataOutputStreamFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TDataOutputStreamFactory.Create;
begin
  inherited Create;
end;
    

class function TDataOutputStreamFactory.getInstance: TDataOutputStreamFactory;
begin
        Exit(TDataOutputStreamFactory.instance);
end;
    

// throws Exception
function TDataOutputStreamFactory.getInstanceForAbFile(file_: TAbFile): TAbDataOutputStream;
var
  idFileOutputStream: TAbFileOutputStream;
  idOutData: TAbDataOutputStream;
begin
        idFileOutputStream := TAbFileOutputStream.createFromAbFile(file_);
        idOutData := TAbDataOutputStream.Create(idFileOutputStream);
        Exit(idOutData);
end;
    

// throws Exception
function TDataOutputStreamFactory.getInstance(filePath: string; fileName: string): TAbDataOutputStream;
var
  fileStreamFactory_: TFileStreamFactory;
  fileOutputStream: TAbFileOutputStream;
  idOutData: TAbDataOutputStream;
begin
        fileStreamFactory_ := TFileStreamFactory.getInstance();
        fileOutputStream := fileStreamFactory_.getFileOutputStreamInstance(filePath, fileName);
        idOutData := TAbDataOutputStream.Create(fileOutputStream);
        Exit(idOutData);
end;

function abConstructTDataOutputStreamFactory: TObject;
begin
  Result := TDataOutputStreamFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TDataOutputStreamFactory, 'org.allbinary.logic.io.DataOutputStreamFactory', @abConstructTDataOutputStreamFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TDataOutputStreamFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.DataOutputStreamFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

