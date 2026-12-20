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
// package org.allbinary.graphics.form
unit ItemIndexPaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, ABCustomItem;

type
  {AB:TYPES}
  TItemIndexPaintable = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TItemIndexPaintable;
    class function abRead_instance: TItemIndexPaintable; static;
    class property instance: TItemIndexPaintable read abRead_instance;
    constructor Create;
        class function getInstance: TItemIndexPaintable; static;
        function paint(graphics_: TGraphics; index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer; virtual;
  end;

implementation

{AB:CODE}
class procedure TItemIndexPaintable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TItemIndexPaintable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TItemIndexPaintable.abRead_instance: TItemIndexPaintable;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TItemIndexPaintable.Create;
begin
  inherited Create;
end;
    

class function TItemIndexPaintable.getInstance: TItemIndexPaintable;
begin
        Exit(TItemIndexPaintable.instance);
end;
    

// throws Exception
function TItemIndexPaintable.paint(graphics_: TGraphics; index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer;
begin
        Exit(0);
end;

function abConstructTItemIndexPaintable: TObject;
begin
  Result := TItemIndexPaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TItemIndexPaintable, 'org.allbinary.graphics.form.ItemIndexPaintable', @abConstructTItemIndexPaintable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TItemIndexPaintable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.form.ItemIndexPaintable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

