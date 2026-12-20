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
// package org.allbinary.layer
unit NullLayer;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, ABLayer;

type
  {AB:TYPES}
  TNullLayer = class(TABLayer)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNullLayer;
    class function abRead_instance: TNullLayer; static;
    class property instance: TNullLayer read abRead_instance;
        class function getInstance: TNullLayer; static;
        constructor Create;
        procedure paint(graphics_: TGraphics); override;
  end;

implementation

{AB:CODE}
class procedure TNullLayer.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNullLayer.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullLayer.abRead_instance: TNullLayer;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TNullLayer.getInstance: TNullLayer;
begin
        Exit(TNullLayer.instance);
end;
    

constructor TNullLayer.Create;
begin
        inherited Create(0, 0);
end;
    

procedure TNullLayer.paint(graphics_: TGraphics);
begin
end;

function abConstructTNullLayer: TObject;
begin
  Result := TNullLayer.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullLayer, 'org.allbinary.layer.NullLayer', @abConstructTNullLayer);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullLayer.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.layer.NullLayer', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

