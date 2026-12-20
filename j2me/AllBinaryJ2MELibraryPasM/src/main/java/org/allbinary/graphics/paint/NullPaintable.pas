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
unit NullPaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Paintable;

type
  {AB:TYPES}
  TNullPaintable = class(TPaintable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNullPaintable;
    class function abRead_SINGLETON: TNullPaintable; static;
    class property SINGLETON: TNullPaintable read abRead_SINGLETON;
        constructor Create;
        class function getInstance: TPaintable; static;
  end;

implementation

{AB:CODE}
class procedure TNullPaintable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNullPaintable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullPaintable.abRead_SINGLETON: TNullPaintable;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TNullPaintable.Create;
begin
    inherited Create;
end;
    

class function TNullPaintable.getInstance: TPaintable;
begin
        Exit(TNullPaintable.SINGLETON);
end;

function abConstructTNullPaintable: TObject;
begin
  Result := TNullPaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullPaintable, 'org.allbinary.graphics.paint.NullPaintable', @abConstructTNullPaintable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullPaintable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.paint.NullPaintable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

