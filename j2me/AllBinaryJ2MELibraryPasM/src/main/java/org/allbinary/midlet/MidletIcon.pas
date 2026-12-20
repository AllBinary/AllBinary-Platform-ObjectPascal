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
// package org.allbinary.midlet
unit MidletIcon;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TMidletIcon = class(TObject)
  public
    class var RESOURCE: string;
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TMidletIcon.Create;
begin
  inherited Create;
end;

function abConstructTMidletIcon: TObject;
begin
  Result := TMidletIcon.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMidletIcon, 'org.allbinary.midlet.MidletIcon', @abConstructTMidletIcon);
  try
  TMidletIcon.RESOURCE := 'icon';
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.midlet.MidletIcon', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

