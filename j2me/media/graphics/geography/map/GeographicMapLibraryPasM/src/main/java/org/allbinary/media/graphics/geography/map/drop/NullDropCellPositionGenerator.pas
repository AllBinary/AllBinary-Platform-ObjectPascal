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
    class var instance: TNullDropCellPositionGenerator;
    constructor Create;
        class function getInstance: TNullDropCellPositionGenerator; static;
  end;

implementation

{AB:CODE}

constructor TNullDropCellPositionGenerator.Create;
begin
  inherited Create;
end;
    

class function TNullDropCellPositionGenerator.getInstance: TNullDropCellPositionGenerator;
begin
        Exit(TNullDropCellPositionGenerator.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TNullDropCellPositionGenerator.instance := TNullDropCellPositionGenerator.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.graphics.geography.map.drop.NullDropCellPositionGenerator', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

