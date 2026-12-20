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
// package org.allbinary.game.input
unit RTSLayerFormFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, RTSLayer, ScrollSelectionForm, RTSLayerFormFactoryInterface;

type
  {AB:TYPES}
  TRTSLayerFormFactory = class(TInterfacedObject, IRTSLayerFormFactoryInterface)
  public
    function JavaObject: TObject;
    constructor Create;
        function getInstance(rtsLayer_: TRTSLayer): TScrollSelectionForm; virtual;
  end;

implementation

{AB:CODE}

function TRTSLayerFormFactory.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TRTSLayerFormFactory.Create;
begin
  inherited Create;
end;
    

function TRTSLayerFormFactory.getInstance(rtsLayer_: TRTSLayer): TScrollSelectionForm;
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTRTSLayerFormFactory: TObject;
begin
  Result := TRTSLayerFormFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRTSLayerFormFactory, 'org.allbinary.game.input.RTSLayerFormFactory', @abConstructTRTSLayerFormFactory);
  TJava.ClinitRan;
  {AB:END}

end.

