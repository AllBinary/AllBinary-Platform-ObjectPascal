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
unit LocationPaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, LocationPaintableInterface;

type
  {AB:TYPES}
  TLocationPaintable = class(TInterfacedObject, ILocationPaintableInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLocationPaintable;
    class function abRead_instance: TLocationPaintable; static;
    class property instance: TLocationPaintable read abRead_instance;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TLocationPaintable; static;
        procedure paintXY(graphics_: TGraphics; x: Integer; y: Integer); virtual;
  end;

implementation

{AB:CODE}
class procedure TLocationPaintable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLocationPaintable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLocationPaintable.abRead_instance: TLocationPaintable;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TLocationPaintable.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TLocationPaintable.Create;
begin
  inherited Create;
end;
    

class function TLocationPaintable.getInstance: TLocationPaintable;
begin
        Exit(TLocationPaintable.instance);
end;
    

procedure TLocationPaintable.paintXY(graphics_: TGraphics; x: Integer; y: Integer);
begin
end;

function abConstructTLocationPaintable: TObject;
begin
  Result := TLocationPaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLocationPaintable, 'org.allbinary.graphics.paint.LocationPaintable', @abConstructTLocationPaintable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLocationPaintable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.paint.LocationPaintable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

