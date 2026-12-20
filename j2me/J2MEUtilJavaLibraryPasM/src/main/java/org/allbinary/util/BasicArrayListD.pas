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
// package org.allbinary.util
unit BasicArrayListD;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayListS;

type
  {AB:TYPES}
  TBasicArrayListD = class(TBasicArrayListS)
  public
        constructor Create;
  end;

implementation
uses
  JsType, JsConstructor;


{AB:CODE}
    

constructor TBasicArrayListD.Create;
begin
        inherited Create(7);
end;

function abConstructTBasicArrayListD: TObject;
begin
  Result := TBasicArrayListD.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicArrayListD, 'org.allbinary.util.BasicArrayListD', @abConstructTBasicArrayListD);
  TJava.ClinitRan;
  {AB:END}

end.

