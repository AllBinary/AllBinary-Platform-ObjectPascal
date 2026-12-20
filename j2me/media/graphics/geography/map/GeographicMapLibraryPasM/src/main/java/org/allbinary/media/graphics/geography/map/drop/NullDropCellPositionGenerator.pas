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
// package org.allbinary.media.graphics.geography.map.drop
unit NullDropCellPositionGenerator;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BaseDropCellPositionGenerator;

type
  {AB:TYPES}
  TNullDropCellPositionGenerator = class(TBaseDropCellPositionGenerator)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNullDropCellPositionGenerator;
    class function abRead_instance: TNullDropCellPositionGenerator; static;
    class property instance: TNullDropCellPositionGenerator read abRead_instance;
    constructor Create;
        class function getInstance: TNullDropCellPositionGenerator; static;
  end;

implementation

{AB:CODE}
class procedure TNullDropCellPositionGenerator.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNullDropCellPositionGenerator.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullDropCellPositionGenerator.abRead_instance: TNullDropCellPositionGenerator;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TNullDropCellPositionGenerator.Create;
begin
  inherited Create;
end;
    

class function TNullDropCellPositionGenerator.getInstance: TNullDropCellPositionGenerator;
begin
        Exit(TNullDropCellPositionGenerator.instance);
end;

function abConstructTNullDropCellPositionGenerator: TObject;
begin
  Result := TNullDropCellPositionGenerator.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullDropCellPositionGenerator, 'org.allbinary.media.graphics.geography.map.drop.NullDropCellPositionGenerator', @abConstructTNullDropCellPositionGenerator);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullDropCellPositionGenerator.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.drop.NullDropCellPositionGenerator', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

