{
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input.form
unit NullRTSFormInputFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RTSFormInput;

type
  {AB:TYPES}
  TNullRTSFormInputFactory = class(TObject)
  public
    class var SINGLETON: TRTSFormInput;
    constructor Create;
        class function getInstance: TRTSFormInput; static;
  end;

implementation
uses
  BasicGroupFactory, Group;


{AB:CODE}

constructor TNullRTSFormInputFactory.Create;
begin
  inherited Create;
end;
    

class function TNullRTSFormInputFactory.getInstance: TRTSFormInput;
begin
        Exit(TNullRTSFormInputFactory.SINGLETON);
end;

function abConstructTNullRTSFormInputFactory: TObject;
begin
  Result := TNullRTSFormInputFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullRTSFormInputFactory, 'org.allbinary.game.input.form.NullRTSFormInputFactory', @abConstructTNullRTSFormInputFactory);
  try
  TNullRTSFormInputFactory.SINGLETON := TRTSFormInput.Create(TBasicGroupFactory.getInstance().NONE_ARRAY);
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.form.NullRTSFormInputFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

