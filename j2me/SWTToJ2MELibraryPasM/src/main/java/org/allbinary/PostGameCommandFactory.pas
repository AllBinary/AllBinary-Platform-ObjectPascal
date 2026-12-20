{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary
unit PostGameCommandFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, MyCanvas;

type
  {AB:TYPES}
  TPostGameCommandFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TPostGameCommandFactory;
    class function abRead_instance: TPostGameCommandFactory; static;
    class property instance: TPostGameCommandFactory read abRead_instance;
    constructor Create;
        class function getInstance: TPostGameCommandFactory; static;
        procedure addCommands(canvas: TMyCanvas); virtual;
  end;

implementation
uses
  MultiPlayerGameFeatureFactory;


{AB:CODE}
class procedure TPostGameCommandFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TPostGameCommandFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TPostGameCommandFactory.abRead_instance: TPostGameCommandFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TPostGameCommandFactory.Create;
begin
  inherited Create;
end;
    

class function TPostGameCommandFactory.getInstance: TPostGameCommandFactory;
begin
        Exit(TPostGameCommandFactory.instance);
end;
    

procedure TPostGameCommandFactory.addCommands(canvas: TMyCanvas);
begin
        TMultiPlayerGameFeatureFactory.getInstance().addCommands(canvas);
end;

function abConstructTPostGameCommandFactory: TObject;
begin
  Result := TPostGameCommandFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPostGameCommandFactory, 'org.allbinary.PostGameCommandFactory', @abConstructTPostGameCommandFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TPostGameCommandFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.PostGameCommandFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

