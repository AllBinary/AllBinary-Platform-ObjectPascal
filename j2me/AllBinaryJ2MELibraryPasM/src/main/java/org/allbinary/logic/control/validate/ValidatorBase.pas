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
// package org.allbinary.logic.control.validate
unit ValidatorBase;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, ABHashtable, ValidatorBaseInterface;

type
  {AB:TYPES}
  TValidatorBase = class(TInterfacedObject, IValidatorBaseInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TValidatorBase;
    class function abRead_instance: TValidatorBase; static;
    class property instance: TValidatorBase read abRead_instance;
    function JavaObject: TObject;
        class function getInstance: TValidatorBase; static;
        constructor Create;
        function isValid: Boolean; virtual;
        function validationInfo: string; virtual;
        function toHashtable: TABHashtable<TObject, TObject>; virtual;
        function toList: TBasicArrayList; virtual;
  end;

implementation
uses
  StdUtil, BooleanFactory, StringUtil, BasicArrayListUtil;


{AB:CODE}
class procedure TValidatorBase.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TValidatorBase.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TValidatorBase.abRead_instance: TValidatorBase;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TValidatorBase.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TValidatorBase.getInstance: TValidatorBase;
begin
        Exit(TValidatorBase.instance);
end;
    

constructor TValidatorBase.Create;
begin
    inherited Create;
end;
    

function TValidatorBase.isValid: Boolean;
begin
        Exit(TBooleanFactory.getInstance().TRUE_);
end;
    

function TValidatorBase.validationInfo: string;
begin
        Exit(TStringUtil.getInstance().EMPTY_STRING);
end;
    

function TValidatorBase.toHashtable: TABHashtable<TObject, TObject>;
begin
        Exit(TStdUtil.getInstance().NULL_TABLE);
end;
    

function TValidatorBase.toList: TBasicArrayList;
begin
        Exit(TBasicArrayListUtil.getInstance().getImmutableInstance());
end;

function abConstructTValidatorBase: TObject;
begin
  Result := TValidatorBase.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TValidatorBase, 'org.allbinary.logic.control.validate.ValidatorBase', @abConstructTValidatorBase);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TValidatorBase.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.control.validate.ValidatorBase', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

