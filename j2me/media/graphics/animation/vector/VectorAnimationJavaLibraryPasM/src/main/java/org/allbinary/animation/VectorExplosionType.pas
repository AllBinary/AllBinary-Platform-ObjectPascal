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
// package org.allbinary.animation
unit VectorExplosionType;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TVectorExplosionType = class(TObject)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TVectorExplosionType.Create;
begin
  inherited Create;
end;

function abConstructTVectorExplosionType: TObject;
begin
  Result := TVectorExplosionType.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TVectorExplosionType, 'org.allbinary.animation.VectorExplosionType', @abConstructTVectorExplosionType);
  TJava.ClinitRan;
  {AB:END}

end.

