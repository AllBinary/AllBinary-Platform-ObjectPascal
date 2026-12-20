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
// package org.allbinary.game.layer
unit SWTUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TSWTUtil = class(TObject)
  public
    class var isSWT: Boolean;
    class var SWT: string;
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TSWTUtil.Create;
begin
  inherited Create;
end;

function abConstructTSWTUtil: TObject;
begin
  Result := TSWTUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSWTUtil, 'org.allbinary.game.layer.SWTUtil', @abConstructTSWTUtil);
  try
  TSWTUtil.isSWT := False;
  TSWTUtil.SWT := 'SWT';
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.SWTUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

