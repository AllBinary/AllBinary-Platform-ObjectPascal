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
// package org.allbinary.graphics.paint
unit NullLocationPaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LocationPaintable;

type
  {AB:TYPES}
  TNullLocationPaintable = class(TLocationPaintable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instanceC: TNullLocationPaintable;
    class function abRead_instanceC: TNullLocationPaintable; static;
    class property instanceC: TNullLocationPaintable read abRead_instanceC;
    constructor Create;
        class function getInstance: TNullLocationPaintable; static;
  end;

implementation

{AB:CODE}
class procedure TNullLocationPaintable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instanceC := TNullLocationPaintable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullLocationPaintable.abRead_instanceC: TNullLocationPaintable;
begin
  abInitStatics();
  Result := abValue_instanceC;
end;


constructor TNullLocationPaintable.Create;
begin
  inherited Create;
end;
    

class function TNullLocationPaintable.getInstance: TNullLocationPaintable;
begin
        Exit(TNullLocationPaintable.instanceC);
end;

function abConstructTNullLocationPaintable: TObject;
begin
  Result := TNullLocationPaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullLocationPaintable, 'org.allbinary.graphics.paint.NullLocationPaintable', @abConstructTNullLocationPaintable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullLocationPaintable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.paint.NullLocationPaintable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

