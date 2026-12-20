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
// package org.allbinary.game.input
unit GameKeyUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TGameKeyUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameKeyUtil;
    class function abRead_instance: TGameKeyUtil; static;
    class property instance: TGameKeyUtil read abRead_instance;
    constructor Create;
        function isDirectionKey(key: Integer): Boolean; virtual;
        class function getInstance: TGameKeyUtil; static;
  end;

implementation
uses
  Canvas;


{AB:CODE}
class procedure TGameKeyUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameKeyUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameKeyUtil.abRead_instance: TGameKeyUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameKeyUtil.Create;
begin
  inherited Create;
end;
    

function TGameKeyUtil.isDirectionKey(key: Integer): Boolean;
begin
        if ((((key) = (TCanvas.UP)) or ((key) = (TCanvas.DOWN))) or ((key) = (TCanvas.LEFT))) or ((key) = (TCanvas.RIGHT)) then begin
            Exit(True);
        end else begin
            Exit(False);
        end;
end;
    

class function TGameKeyUtil.getInstance: TGameKeyUtil;
begin
        Exit(TGameKeyUtil.instance);
end;

function abConstructTGameKeyUtil: TObject;
begin
  Result := TGameKeyUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameKeyUtil, 'org.allbinary.game.input.GameKeyUtil', @abConstructTGameKeyUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameKeyUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.GameKeyUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

