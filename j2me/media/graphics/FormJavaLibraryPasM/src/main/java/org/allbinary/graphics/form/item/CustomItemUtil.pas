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
// package org.allbinary.graphics.form.item
unit CustomItemUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABCustomItem;

type
  {AB:TYPES}
  TCustomItemUtil = class(TObject)
  public
    CUSTOM_ITEM_ARRAY: TArray<TABCustomItem>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TCustomItemUtil;
    class function abRead_instance: TCustomItemUtil; static;
    class property instance: TCustomItemUtil read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TCustomItemUtil; static;
  end;

implementation

{AB:CODE}

procedure TCustomItemUtil.InitFields;
begin
  Self.CUSTOM_ITEM_ARRAY := nil;
end;
class procedure TCustomItemUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TCustomItemUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TCustomItemUtil.abRead_instance: TCustomItemUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TCustomItemUtil.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TCustomItemUtil.getInstance: TCustomItemUtil;
begin
        Exit(TCustomItemUtil.instance);
end;

function abConstructTCustomItemUtil: TObject;
begin
  Result := TCustomItemUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCustomItemUtil, 'org.allbinary.graphics.form.item.CustomItemUtil', @abConstructTCustomItemUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TCustomItemUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.form.item.CustomItemUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

