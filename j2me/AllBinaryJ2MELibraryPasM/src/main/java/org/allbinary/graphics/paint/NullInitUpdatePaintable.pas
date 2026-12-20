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
unit NullInitUpdatePaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, InitUpdatePaintable;

type
  {AB:TYPES}
  TNullInitUpdatePaintable = class(TInitUpdatePaintable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNullInitUpdatePaintable;
    class function abRead_SINGLETON: TNullInitUpdatePaintable; static;
    class property SINGLETON: TNullInitUpdatePaintable read abRead_SINGLETON;
        constructor Create;
        class function getInstance: TInitUpdatePaintable; static;
  end;

implementation

{AB:CODE}
class procedure TNullInitUpdatePaintable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNullInitUpdatePaintable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullInitUpdatePaintable.abRead_SINGLETON: TNullInitUpdatePaintable;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TNullInitUpdatePaintable.Create;
begin
    inherited Create;
end;
    

class function TNullInitUpdatePaintable.getInstance: TInitUpdatePaintable;
begin
        Exit(TNullInitUpdatePaintable.SINGLETON);
end;

function abConstructTNullInitUpdatePaintable: TObject;
begin
  Result := TNullInitUpdatePaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullInitUpdatePaintable, 'org.allbinary.graphics.paint.NullInitUpdatePaintable', @abConstructTNullInitUpdatePaintable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullInitUpdatePaintable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.paint.NullInitUpdatePaintable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

