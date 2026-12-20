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
unit ItemIndexDx;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABCustomItem;

type
  {AB:TYPES}
  TItemIndexDx = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TItemIndexDx;
    class function abRead_instance: TItemIndexDx; static;
    class property instance: TItemIndexDx read abRead_instance;
    constructor Create;
        class function getInstance: TItemIndexDx; static;
        function getDx(index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer; virtual;
  end;

implementation

{AB:CODE}
class procedure TItemIndexDx.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TItemIndexDx.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TItemIndexDx.abRead_instance: TItemIndexDx;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TItemIndexDx.Create;
begin
  inherited Create;
end;
    

class function TItemIndexDx.getInstance: TItemIndexDx;
begin
        Exit(TItemIndexDx.instance);
end;
    

// throws Exception
function TItemIndexDx.getDx(index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer;
begin
        Exit(0);
end;

function abConstructTItemIndexDx: TObject;
begin
  Result := TItemIndexDx.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TItemIndexDx, 'org.allbinary.graphics.form.ItemIndexDx', @abConstructTItemIndexDx);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TItemIndexDx.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.form.ItemIndexDx', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

