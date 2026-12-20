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
// package org.allbinary.game.configuration
unit GameOptionsFormFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CommandListener, BasicColor, CommandForm, LogUtil;

type
  {AB:TYPES}
  TGameOptionsFormFactory = class(TObject)
  public
    logUtil: TLogUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameOptionsFormFactory;
    class function abRead_instance: TGameOptionsFormFactory; static;
    class property instance: TGameOptionsFormFactory read abRead_instance;
    procedure InitFields;
        constructor Create;
        class function getInstance: TGameOptionsFormFactory; static;
        function init(commandListener_: ICommandListener; title: string; backgrounBasicColor: TBasicColor; foregroundBasicColor: TBasicColor): TCommandForm; virtual;
  end;

implementation
uses
  GameOptionsForm, CommonStrings;


{AB:CODE}

procedure TGameOptionsFormFactory.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;
class procedure TGameOptionsFormFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameOptionsFormFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameOptionsFormFactory.abRead_instance: TGameOptionsFormFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

constructor TGameOptionsFormFactory.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TGameOptionsFormFactory.getInstance: TGameOptionsFormFactory;
begin
        Exit(TGameOptionsFormFactory.instance);
end;
    

function TGameOptionsFormFactory.init(commandListener_: ICommandListener; title: string; backgrounBasicColor: TBasicColor; foregroundBasicColor: TBasicColor): TCommandForm;
var
  commonStrings_: TCommonStrings;
begin
        try
            Exit(TGameOptionsForm.Create(commandListener_, title, backgrounBasicColor, foregroundBasicColor));
        except
            on e: SysUtils.Exception do begin
            commonStrings_ := TCommonStrings.getInstance();
            Self.logUtil.put(commonStrings_.EXCEPTION, TJava.Box(Self), commonStrings_.INIT, TJava.Box(e));
            Exit(TCommandForm.getNullCommandForm());
            end;
        end;
end;

function abConstructTGameOptionsFormFactory: TObject;
begin
  Result := TGameOptionsFormFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameOptionsFormFactory, 'org.allbinary.game.configuration.GameOptionsFormFactory', @abConstructTGameOptionsFormFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameOptionsFormFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.GameOptionsFormFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

