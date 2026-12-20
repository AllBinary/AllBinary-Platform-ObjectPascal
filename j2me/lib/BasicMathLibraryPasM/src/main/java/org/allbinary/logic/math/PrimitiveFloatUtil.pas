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
// package org.allbinary.logic.math
unit PrimitiveFloatUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TPrimitiveFloatUtil = class(TObject)
  public
        constructor Create;
        class function getArrayInstance: TArray<Single>; static;
  end;

implementation

{AB:CODE}
    

constructor TPrimitiveFloatUtil.Create;
begin
    inherited Create;
end;
    

class function TPrimitiveFloatUtil.getArrayInstance: TArray<Single>;
begin
        Exit(nil);
end;

function abConstructTPrimitiveFloatUtil: TObject;
begin
  Result := TPrimitiveFloatUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TPrimitiveFloatUtil, 'org.allbinary.logic.math.PrimitiveFloatUtil', @abConstructTPrimitiveFloatUtil);
  TJava.ClinitRan;
  {AB:END}

end.

