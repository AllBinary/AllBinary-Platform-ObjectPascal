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
// package org.allbinary.logic.communication.log.config.type
unit LogConfigTypes;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList;

type
  {AB:TYPES}
  TLogConfigTypes = class(TObject)
  public
    class var LOGGING: TBasicArrayList;
        constructor Create;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}
    

constructor TLogConfigTypes.Create;
begin
    inherited Create;
end;

function abConstructTLogConfigTypes: TObject;
begin
  Result := TLogConfigTypes.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLogConfigTypes, 'org.allbinary.logic.communication.log.config.type.LogConfigTypes', @abConstructTLogConfigTypes);
  try
  TLogConfigTypes.LOGGING := TBasicArrayListD.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.communication.log.config.type.LogConfigTypes', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

