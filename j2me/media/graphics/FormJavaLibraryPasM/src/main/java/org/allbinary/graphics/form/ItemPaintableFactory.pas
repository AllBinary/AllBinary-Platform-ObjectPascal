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
// package org.allbinary.graphics.form
unit ItemPaintableFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ItemPaintable, PaintableForm;

type
  {AB:TYPES}
  TItemPaintableFactory = class(TItemPaintable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TItemPaintableFactory;
    class function abRead_instance: TItemPaintableFactory; static;
    class property instance: TItemPaintableFactory read abRead_instance;
    constructor Create;
        class function getInstance: TItemPaintableFactory; static;
        function getInstanceItemPaintable(paintableForm_: TPaintableForm): TItemPaintable; virtual;
  end;

implementation

{AB:CODE}
class procedure TItemPaintableFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TItemPaintableFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TItemPaintableFactory.abRead_instance: TItemPaintableFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TItemPaintableFactory.Create;
begin
  inherited Create;
end;
    

class function TItemPaintableFactory.getInstance: TItemPaintableFactory;
begin
        Exit(TItemPaintableFactory.instance);
end;
    

// throws Exception
function TItemPaintableFactory.getInstanceItemPaintable(paintableForm_: TPaintableForm): TItemPaintable;
begin
        Exit(TItemPaintableFactory.instance);
end;

function abConstructTItemPaintableFactory: TObject;
begin
  Result := TItemPaintableFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TItemPaintableFactory, 'org.allbinary.graphics.form.ItemPaintableFactory', @abConstructTItemPaintableFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TItemPaintableFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.form.ItemPaintableFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

