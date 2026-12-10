{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.media.image
unit ImageSwtUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TImageSwtUtil = class(TObject)
  public
    class var instance: TImageSwtUtil;
    constructor Create;
        class function getInstance: TImageSwtUtil; static;
  end;

implementation
uses
  SwtGraphicsColor, RGB, BareMain;


{AB:CODE}

constructor TImageSwtUtil.Create;
begin
  inherited Create;
end;
    

class function TImageSwtUtil.getInstance: TImageSwtUtil;
begin
        Exit(TImageSwtUtil.instance);
end;

initialization
  {AB:INITIALIZATION}
  try
  TImageSwtUtil.instance := TImageSwtUtil.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.image.ImageSwtUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

