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
// package org.allbinary.graphics
unit Anchor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAnchor = class(TObject)
  public
    class var TOP_LEFT: Integer;
    constructor Create;
  end;

implementation
uses
  Graphics;


{AB:CODE}

constructor TAnchor.Create;
begin
  inherited Create;
end;

function abConstructTAnchor: TObject;
begin
  Result := TAnchor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAnchor, 'org.allbinary.graphics.Anchor', @abConstructTAnchor);
  try
  TAnchor.TOP_LEFT := (TGraphics.TOP) and (TGraphics.LEFT);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.Anchor', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

