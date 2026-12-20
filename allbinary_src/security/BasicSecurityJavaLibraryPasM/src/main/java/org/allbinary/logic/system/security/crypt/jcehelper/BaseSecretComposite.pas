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
// package org.allbinary.logic.system.security.crypt.jcehelper
unit BaseSecretComposite;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TBaseSecretComposite = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_SECRET_COMPOSITE: TBaseSecretComposite;
    class function abRead_NULL_SECRET_COMPOSITE: TBaseSecretComposite; static;
    class property NULL_SECRET_COMPOSITE: TBaseSecretComposite read abRead_NULL_SECRET_COMPOSITE;
    constructor Create;
        function encrypt(array_: TArray<ShortInt>): TArray<ShortInt>; virtual;
        function decrypt(array_: TArray<ShortInt>): TArray<ShortInt>; virtual;
  end;

implementation
uses
  NullUtil;


{AB:CODE}
class procedure TBaseSecretComposite.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_SECRET_COMPOSITE := TBaseSecretComposite.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBaseSecretComposite.abRead_NULL_SECRET_COMPOSITE: TBaseSecretComposite;
begin
  abInitStatics();
  Result := abValue_NULL_SECRET_COMPOSITE;
end;


constructor TBaseSecretComposite.Create;
begin
  inherited Create;
end;
    

// throws Exception
function TBaseSecretComposite.encrypt(array_: TArray<ShortInt>): TArray<ShortInt>;
begin
        Exit(TNullUtil.getInstance().NULL_BYTE_ARRAY);
end;
    

// throws Exception
function TBaseSecretComposite.decrypt(array_: TArray<ShortInt>): TArray<ShortInt>;
begin
        Exit(TNullUtil.getInstance().NULL_BYTE_ARRAY);
end;

function abConstructTBaseSecretComposite: TObject;
begin
  Result := TBaseSecretComposite.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBaseSecretComposite, 'org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite', @abConstructTBaseSecretComposite);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBaseSecretComposite.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

