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
// package org.allbinary.media
unit ScaleProperties;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TScaleProperties = class(TObject)
  public
    scaleX: Single;
    scaleY: Single;
    scaleWidth: Integer;
    scaleHeight: Integer;
    shouldScale: Boolean;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TScaleProperties;
    class function abRead_instance: TScaleProperties; static;
    class property instance: TScaleProperties read abRead_instance;
    procedure InitFields;
    constructor Create;
        function toString: string; override;
  end;

implementation
uses
  StringMaker, CommonLabels;


{AB:CODE}

procedure TScaleProperties.InitFields;
begin
  Self.scaleX := 1.0;
  Self.scaleY := 1.0;
  
  
  
end;
class procedure TScaleProperties.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TScaleProperties.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TScaleProperties.abRead_instance: TScaleProperties;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TScaleProperties.Create;
begin
  inherited Create;
  InitFields;
end;
    

function TScaleProperties.toString: string;
var
  abT1: TStringMaker;
begin
        abT1 := nil;
    try
        Exit(TJava.Assign<TStringMaker>(abT1, TStringMaker.Create()).append(TCommonLabels.getInstance().COLON_SEP).appendboolean(Self.shouldScale).append('scaleX: ').appendfloat(Self.scaleX).append('scaleY: ').appendfloat(Self.scaleY).append('scaleWidth: ').appendint(Self.scaleWidth).append('scaleHeight: ').appendint(Self.scaleHeight).toString());
    finally
        abT1.Free;
    end;
end;

function abConstructTScaleProperties: TObject;
begin
  Result := TScaleProperties.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScaleProperties, 'org.allbinary.media.ScaleProperties', @abConstructTScaleProperties);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TScaleProperties.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.media.ScaleProperties', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

