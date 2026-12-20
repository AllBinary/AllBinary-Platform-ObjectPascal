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
// package org.allbinary.canvas
unit GameGlobalsFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GPoint;

type
  {AB:TYPES}
  TGameGlobalsFactory = class(TObject)
  public
    newCanvas: Boolean;
    newDisplaybleTime: Int64;
    point: TGPoint;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameGlobalsFactory;
    class function abRead_instance: TGameGlobalsFactory; static;
    class property instance: TGameGlobalsFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameGlobalsFactory; static;
  end;

implementation
uses
  PointFactory;


{AB:CODE}

procedure TGameGlobalsFactory.InitFields;
begin
  Self.newCanvas := True;
  Self.newDisplaybleTime := Int64(Low(Integer));
  Self.point := TPointFactory.getInstance().ZERO_ZERO;
end;
class procedure TGameGlobalsFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameGlobalsFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameGlobalsFactory.abRead_instance: TGameGlobalsFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameGlobalsFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameGlobalsFactory.getInstance: TGameGlobalsFactory;
begin
        Exit(TGameGlobalsFactory.instance);
end;

function abConstructTGameGlobalsFactory: TObject;
begin
  Result := TGameGlobalsFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameGlobalsFactory, 'org.allbinary.canvas.GameGlobalsFactory', @abConstructTGameGlobalsFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameGlobalsFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.canvas.GameGlobalsFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

