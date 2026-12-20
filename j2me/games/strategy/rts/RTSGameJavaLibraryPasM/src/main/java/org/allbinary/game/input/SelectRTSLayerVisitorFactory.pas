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
unit SelectRTSLayerVisitorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Visitor, SelectedRTSLayersPlayerGameInput, SelectRTSLayerVisitorFactoryInterface;

type
  {AB:TYPES}
  TSelectRTSLayerVisitorFactory = class(TInterfacedObject, ISelectRTSLayerVisitorFactoryInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSelectRTSLayerVisitorFactory;
    class function abRead_instance: TSelectRTSLayerVisitorFactory; static;
    class property instance: TSelectRTSLayerVisitorFactory read abRead_instance;
    function JavaObject: TObject;
        class function getInstance: TSelectRTSLayerVisitorFactory; static;
        constructor Create;
        function create_(selectedRTSLayersPlayerGameInput_: TSelectedRTSLayersPlayerGameInput): TVisitor; virtual;
  end;

implementation
uses
  SelectRTSLayerVisitor;


{AB:CODE}
class procedure TSelectRTSLayerVisitorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSelectRTSLayerVisitorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSelectRTSLayerVisitorFactory.abRead_instance: TSelectRTSLayerVisitorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TSelectRTSLayerVisitorFactory.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TSelectRTSLayerVisitorFactory.getInstance: TSelectRTSLayerVisitorFactory;
begin
        Exit(TSelectRTSLayerVisitorFactory.instance);
end;
    

constructor TSelectRTSLayerVisitorFactory.Create;
begin
    inherited Create;
end;
    

function TSelectRTSLayerVisitorFactory.create_(selectedRTSLayersPlayerGameInput_: TSelectedRTSLayersPlayerGameInput): TVisitor;
begin
        Exit(TSelectRTSLayerVisitor.Create());
end;

function abConstructTSelectRTSLayerVisitorFactory: TObject;
begin
  Result := TSelectRTSLayerVisitorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSelectRTSLayerVisitorFactory, 'org.allbinary.game.input.SelectRTSLayerVisitorFactory', @abConstructTSelectRTSLayerVisitorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSelectRTSLayerVisitorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.SelectRTSLayerVisitorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

